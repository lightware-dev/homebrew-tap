# Lightware Homebrew Tap

Homebrew casks for [Lightware](https://blurtvoice.com) apps.

## Install

```sh
brew install --cask lightware-dev/tap/blurt
```

`brew` auto-adds the tap on first use. To tap it explicitly:

```sh
brew tap lightware-dev/tap
brew install --cask blurt
```

## Upgrade

```sh
brew upgrade --cask blurt
```

## Casks

| Cask    | Description                                                              |
| ------- | ------------------------------------------------------------------------ |
| `blurt` | Menu-bar dictation client that types your speech into the focused field. |

The `blurt` cask is updated automatically by the [blurt](https://github.com/lightware-dev/blurt)
release workflow whenever a `v*` tag is published — the version and checksum are
bumped straight from the notarized GitHub Release, so no manual edits are needed here.
