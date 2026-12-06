# Nouverse Homebrew Tap

Homebrew formulae and casks for tools made by [Nouverse Technologies](https://nouverse.com).

| Name | Kind | What it is |
| --- | --- | --- |
| [nouclip](https://github.com/nouverse/nouclip) | formula | High-performance AI video clipper & auto-shorts generator |
| [nouride-home](https://github.com/nouverse/nouride-home) | cask | Nouride Home for the Mac: runs Nouride on this computer, or opens one on another, and shows its dashboard |

## Install

```bash
brew install nouverse/tap/nouclip
brew install --cask nouverse/tap/nouride-home
```

Since Homebrew 6.0.0 a tap that is not Homebrew's own must be trusted before its code is loaded
([Tap Trust](https://docs.brew.sh/Tap-Trust)). Installing by the full name, as above, trusts only that formula or
cask. To install by the short name instead, trust it first:

```bash
brew tap nouverse/tap
brew trust --cask nouverse/tap/nouride-home
brew install --cask nouride-home
```

## nouride-home

- Apple silicon only, macOS 13 (Ventura) or later.
- The app is signed ad-hoc, not with an Apple Developer ID, and is not notarized. macOS refuses to open a quarantined
  app like that, so the cask removes the quarantine attribute from `Nouride Home.app` after installing it
  (`postflight_steps`). Homebrew itself has no option for this any more: `--no-quarantine` was removed in Homebrew 6.0.14.
- `Casks/nouride-home.rb` is kept at the latest release by nouverse/nouride-home's Release workflow, which sets
  `version` and `sha256` to the `.dmg` it has just attached to the release. It pushes with a deploy key of this
  repository.
- `brew uninstall --cask nouride-home` removes the app. `brew uninstall --zap --cask nouride-home` also removes
  everything the app keeps in `~/Library`, including the Nouride it installed on this Mac and all of its data.

## Checks

`.github/workflows/audit.yml` runs `brew style` and `brew audit --cask` on a Mac for every change to `Casks/`.

## License

MIT © [Nouverse Technologies](https://nouverse.com)
