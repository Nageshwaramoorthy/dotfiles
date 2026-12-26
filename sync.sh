#!/bin/bash

set -euo pipefail

# Dotfiles repository
REPO="$HOME/dotfiles"

cd "$REPO"

echo "Starting dotfiles backup..."

# Hyprland
mkdir -p hypr
cp "$HOME/.config/hypr/hyprland.lua" hypr/
cp "$HOME/.config/hypr/rice.lua" hypr/
cp "$HOME/.config/hypr/noctalia.lua" hypr/

# Noctalia
mkdir -p noctalia
cp "$HOME/.config/noctalia/rice.toml" noctalia/
cp "$HOME/.local/state/noctalia/settings.toml" noctalia/

# Kitty
mkdir -p kitty
cp -a "$HOME/.config/kitty/." kitty/

echo ""
echo "Backup completed."
echo ""
echo "Reviewing Git changes:"
git status --short
