# Annotated structure — macos-devtools

```
macos-devtools/
├── README.md           # Badges, one-liner install, package table
├── setup.sh            # Idempotent bootstrap; prefers Brewfile when present
├── Brewfile            # Declarative formulae + casks for `brew bundle`
├── .gitignore          # macOS junk, Brewfile.lock.json, logs
├── STRUCTURE.md        # This file
└── LICENSE             # MIT (to add)
```

## Extension points

| Goal | Action |
|------|--------|
| Add a CLI tool | Add `brew "name"` to Brewfile; re-run `./setup.sh` |
| Add a cask | Add `cask "name"` to Brewfile |
| Pin versions | Use `brew "formula", version: "x.y"` in Brewfile |
| Optional stacks | Comment blocks in Brewfile (e.g. libusb, docker) |

## Design notes

- `setup.sh` checks for existing installs before `brew install` when falling back without Brewfile.
- With Brewfile present, `brew bundle install --no-upgrade` keeps repeat runs fast.
- Targets `/opt/homebrew` on Apple Silicon only; Intel Macs are out of scope.
