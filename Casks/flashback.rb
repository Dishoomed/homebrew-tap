cask "flashback" do
  version "1.0.2"
  sha256 "4c7c69f832293e79d56ac1a949e4b654066331b614b706fbffbf34e8d2889017"

  url "https://github.com/arsalaanzaidi/Flashback/releases/download/v#{version}/Flashback-#{version}.zip"
  name "Flashback"
  desc "Clipboard history manager with a Spotlight-style panel"
  homepage "https://flashback.dishoomed.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "flashback.app", target: "Flashback.app"

  uninstall quit: "com.arsalaan.flashback"

  zap trash: [
    "~/Library/Application Support/clipboard-manager",
    "~/Library/Caches/com.arsalaan.flashback",
    "~/Library/Preferences/com.arsalaan.flashback.plist",
    "~/Library/WebKit/com.arsalaan.flashback",
  ]

  caveats <<~EOS
    Flashback is not notarized by Apple yet, so macOS blocks it the first time it opens.
    To allow it once: open Flashback, click Done, then go to
    System Settings > Privacy & Security and click "Open Anyway".

    Press Option-Space to open the panel.
  EOS
end
