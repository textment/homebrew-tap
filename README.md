# Textment Homebrew Tap

Homebrew tap for apps by Textment.

## Apps

| Cask | Description | Requirements | Links |
|------|-------------|--------------|-------|
| `macpack` | Back up and restore configuration files and dotfiles | macOS 11+ on Apple Silicon (arm64) | [Website](https://macpack.textment.com/) · [Releases](https://github.com/textment/macpack/releases) |
| `vimong` | Document viewer driven by Vim keybindings | macOS on Apple Silicon (arm64) | [Website](https://vimong.app/) · [Releases](https://github.com/textment/vimong/releases) |

## Install

```sh
brew tap textment/tap
brew trust textment/tap
brew install -y --cask <cask>
```

Homebrew refuses to load casks from third-party taps until you trust them.
`brew trust textment/tap` trusts every cask in this tap. To trust only one cask, use `brew trust --cask textment/tap/<cask>` instead.

## Update

```sh
brew update
brew upgrade -y --cask <cask>
```

`-y` skips Homebrew's confirmation prompt (Homebrew 6.0+; drop it on older versions).

## Uninstall

```sh
brew uninstall --cask <cask>
```

To also remove app data (settings, caches, saved state):

```sh
brew uninstall --zap --cask <cask>
```

Replace `<cask>` with a name from the table above, e.g. `vimong`.
