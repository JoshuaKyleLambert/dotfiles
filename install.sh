#!/usr/bin/env bash
set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="$HOME/.local/bin"
mkdir -p "$BIN_DIR" "$HOME/.config"

# 1. Symlink configuration files
ln -sf "$DOTFILES_DIR/.zshrc" "$HOME/.zshrc"
ln -sf "$DOTFILES_DIR/.gitconfig" "$HOME/.gitconfig"
ln -sf "$DOTFILES_DIR/config/starship.toml" "$HOME/.config/starship.toml"

# 2. Install Starship if missing (fast, non-interactive)
if ! command -v starship &> /dev/null; then
    curl -sS https://starship.rs | sh -s -- -y -b "$BIN_DIR" > /dev/null
fi

# 3. Install zoxide if missing
if ! command -v zoxide &> /dev/null; then
    curl -sSfL https://githubusercontent.com | sh > /dev/null
fi

echo "Dotfiles installed successfully."
