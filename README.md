# bunnyloop7 Homebrew Tap

Personal [Homebrew](https://brew.sh) tap for macOS apps and CLI tools by [@bunnyloop7](https://github.com/bunnyloop7).

## Available Packages

### Casks (macOS Apps)

| Cask | Description | Install |
| :--- | :--- | :--- |
| [`macbatteryguard`](https://github.com/bunnyloop7/MacBatteryGuard) | Apple Silicon battery longevity & coding-agent sleep prevention menu bar app (macOS 14+, arm64) | `brew install --cask bunnyloop7/tap/macbatteryguard` |

## Usage

```zsh
brew tap bunnyloop7/tap
brew install --cask macbatteryguard
```

Or install directly in one command:

```zsh
brew install --cask bunnyloop7/tap/macbatteryguard
```

### Upgrade & Uninstall

```zsh
brew upgrade --cask macbatteryguard
brew uninstall --cask macbatteryguard
```

> **Note for ad-hoc signed apps:** Apps that are not yet notarized with a paid Apple Developer ID may trigger macOS Gatekeeper on first launch. Follow the `caveats` printed by Homebrew after installation to clear the quarantine attribute if needed.
