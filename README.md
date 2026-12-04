# Dishoomed Homebrew tap

Homebrew casks for apps made by Dishoomed.

## Flashback

Clipboard history for macOS. Website: https://flashback.dishoomed.com

```bash
brew tap dishoomed/tap
```

```bash
brew trust --cask dishoomed/tap/flashback
```

```bash
brew install --cask dishoomed/tap/flashback
```

Homebrew only loads casks from taps outside its official catalogue after you trust them; the second command trusts just this one cask.

Flashback isn't notarized by Apple yet, so the first launch is blocked: open it once, click Done, then go to System Settings > Privacy & Security and click **Open Anyway**.

Update with `brew upgrade --cask flashback`. Remove with `brew uninstall --cask flashback`, or add `--zap` to also delete its history and settings.

## Releasing a new version

When a new Flashback release is published on GitHub:

1. Set `version` in `Casks/flashback.rb` to the new number.
2. Set `sha256` to the new download's checksum (download it and run `shasum -a 256 <file>`).
3. If the release asset changed name or format (for example `.zip` to `.dmg`), update `url` and the `app` line to match.
4. Check it, then commit and push:

   ```bash
   brew audit --cask --online dishoomed/tap/flashback
   brew style dishoomed/tap
   ```
