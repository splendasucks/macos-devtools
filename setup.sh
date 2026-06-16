#!/usr/bin/env bash
# setup.sh — Idempotent Homebrew bootstrap for macOS Sequoia (arm64)
# splendasucks/macos-devtools
set -euo pipefail

readonly BREW_PREFIX="/opt/homebrew"
readonly REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

log() { printf '==> %s\n' "$*"; }
warn() { printf 'warning: %s\n' "$*" >&2; }

ensure_path() {
  if [[ ":$PATH:" != *":${BREW_PREFIX}/bin:"* ]]; then
    export PATH="${BREW_PREFIX}/bin:${BREW_PREFIX}/sbin:${PATH}"
  fi
}

install_homebrew() {
  if command -v brew >/dev/null 2>&1; then
    log "Homebrew already installed: $(brew --version | head -1)"
    return 0
  fi
  log "Installing Homebrew..."
  NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  ensure_path
}

install_xcode_clt() {
  if xcode-select -p >/dev/null 2>&1; then
    log "Xcode Command Line Tools present"
    return 0
  fi
  log "Installing Xcode Command Line Tools (GUI prompt may appear)..."
  xcode-select --install || true
  warn "Complete the CLT install dialog, then re-run this script."
}

brew_install() {
  local formula="$1"
  if brew list --formula "$formula" &>/dev/null; then
    log "Already installed: $formula"
  else
    log "Installing: $formula"
    brew install "$formula"
  fi
}

brew_install_cask() {
  local cask="$1"
  if brew list --cask "$cask" &>/dev/null; then
    log "Already installed (cask): $cask"
  else
    log "Installing (cask): $cask"
    brew install --cask "$cask"
  fi
}

main() {
  log "macos-devtools bootstrap (arm64 / Sequoia)"
  install_xcode_clt
  install_homebrew
  ensure_path

  log "Updating Homebrew..."
  brew update

  if [[ -f "${REPO_DIR}/Brewfile" ]]; then
    log "Installing from Brewfile..."
    brew bundle install --file="${REPO_DIR}/Brewfile" --no-upgrade
  else
  warn "Brewfile not found; installing default formulae"
    local formulae=(node bun uv git gh jq ripgrep fd bat fzf)
    for f in "${formulae[@]}"; do
      brew_install "$f"
    done
    brew_install_cask "cursor"
  fi

  log "Done. Open a new shell or: source ~/.bash_profile"
  log "Verify: uv --version && node --version && gh --version"
}

main "$@"
