# homebrew-voicemill

Homebrew tap for [voicemill](https://github.com/fidpa/voicemill), the local English speech
output for Claude Code as an app in the menu bar. Apple Silicon only, macOS 15 or later.

## Installation

```bash
brew tap fidpa/voicemill
brew trust --tap fidpa/voicemill
brew install --cask voicemill
```

`brew trust` needs Homebrew 7 or later: it loads casks from taps outside Homebrew only after
you trust them.

Then start voicemill from the Applications folder; the app guides you through the setup.

## Update and remove

```bash
brew upgrade --cask voicemill
```

Before removing, choose "Conversation mode, Remove …" in the menu of voicemill, then:

```bash
brew uninstall --cask voicemill
```

`--zap` also deletes the settings of the app. The speech models in the Hugging Face cache
(`~/.cache/huggingface`), the log and the settings file under `~/.config/voicemill` stay,
because a clone of the repo uses them as well.

## Maintenance

`version` and `sha256` in `Casks/voicemill.rb` are set by the workflow `release.yml` in the
repo fidpa/voicemill with every release. Everything else is changed by hand only and then
checked with `brew style` and `brew audit --cask --strict --online`.
