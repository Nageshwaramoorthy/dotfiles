#!/bin/bash
cd ~/dotfiles
mkdir -p hypr noctalia/config
cp -r ~/.config/hypr/. hypr/
cp -r ~/.config/noctalia/. noctalia/config/ 2>/dev/null
cp ~/.local/state/noctalia/settings.toml noctalia/ 2>/dev/null
git status --short
