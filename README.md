# Homebrew tap for Nuzky

[Nuzky](https://nuzky.app) is a free, open-source video editor. On macOS 15 or newer with Apple Silicon:

```sh
brew install nuzkyapp/tap/nuzky
```

Nuzky updates itself. `Casks/nuzky.rb` is copied from [`packaging/homebrew/nuzky.rb`](https://github.com/nuzkyapp/nuzky/blob/main/packaging/homebrew/nuzky.rb) when a release is published, so change it there.

Installed it before 7 December 2026, 14:08 UTC? Uninstall with `brew uninstall nuzky`, without `--zap`: the cask from then also moved the folder with your projects to the Trash.
