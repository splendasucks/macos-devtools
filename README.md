# macos-devtools

[![macOS](https://img.shields.io/badge/macOS-Sequoia-blue.svg)](https://www.apple.com/macos/)
[![Platform](https://img.shields.io/badge/platform-Apple%20Silicon%20(M1%2B)-lightgrey.svg)]()
[![License](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)

Curated Homebrew + shell bootstrap for **macOS Sequoia** on **Apple Silicon** (tested on M1 Max, 64 GB RAM). Installs the CLI tools and GUI apps used daily for Python, Node, Git, and Cursor development.

## What's included

| Category | Packages |
|----------|----------|
| Runtime | Node.js, Bun |
| Python | uv (Astral package manager) |
| Git / GitHub | git, gh |
| CLI utilities | jq, ripgrep (`rg`), fd, bat, fzf |
| Editor | Cursor (Homebrew cask) |
| Foundation | Homebrew itself (if missing) |

## Prerequisites

- macOS Sequoia (15.x) on arm64
- Administrator account (for Homebrew install)
- Xcode Command Line Tools: `xcode-select --install`

## One-command install

```bash
curl -fsSL https://raw.githubusercontent.com/splendasucks/macos-devtools/main/setup.sh | bash
```

Or clone and run locally:

```bash
git clone https://github.com/splendasucks/macos-devtools.git
cd macos-devtools
chmod +x setup.sh
./setup.sh
```

The script is **idempotent**—safe to run again after adding packages to the Brewfile.

## Declarative install (Brewfile)

```bash
brew bundle install --file=Brewfile
```

## Project structure

```
macos-devtools/
├── README.md           # Badges, one-liner install, package table
├── LICENSE             # MIT
├── setup.sh            # Idempotent bootstrap (executable)
├── Brewfile            # brew bundle manifest
├── .gitignore          # macOS + shell artifacts
└── STRUCTURE.md        # Extension notes
```

See [STRUCTURE.md](STRUCTURE.md) for how to add packages and optional bundles.

## Post-install

```bash
# Verify toolchain
brew --version
uv --version
node --version
bun --version
gh auth status
```

## License

MIT — see [LICENSE](LICENSE).
