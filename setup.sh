#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"

if ! command -v brew >/dev/null 2>&1; then
  if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  else
    echo "Error: Homebrew is not installed. Install it from https://brew.sh/ja/ first." >&2
    exit 1
  fi
fi

echo "==> Installing packages from Brewfile"
brew bundle --file="$DOTFILES_DIR/Brewfile"

link_item() {
  local src="$1"
  local dst="$2"

  if [[ -L "$dst" && "$(readlink "$dst")" == "$src" ]]; then
    echo "  [ok] $dst"
    return
  fi

  if [[ -e "$dst" || -L "$dst" ]]; then
    local backup="${dst}.bak.$(date +%Y%m%d%H%M%S)"
    echo "  [backup] $dst -> $backup"
    mv "$dst" "$backup"
  fi

  mkdir -p "$(dirname "$dst")"
  ln -s "$src" "$dst"
  echo "  [link] $dst -> $src"
}

echo "==> Linking config files"
link_item "$DOTFILES_DIR/config/git/config" "$HOME/.gitconfig"
link_item "$DOTFILES_DIR/config/zsh/zprofile" "$HOME/.zprofile"
link_item "$DOTFILES_DIR/config/zsh/zshrc" "$HOME/.zshrc"
link_item "$DOTFILES_DIR/config/karabiner" "$HOME/.config/karabiner"
link_item "$DOTFILES_DIR/bin/op-ai" "$HOME/.local/bin/op-ai"

if command -v uv >/dev/null 2>&1; then
  echo "==> Installing default Python with uv"
  uv python install --default
fi

echo "==> Done! Open a new terminal and continue with the manual steps in README.md."
