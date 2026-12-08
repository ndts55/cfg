#!/usr/bin/bash

echo "[STOW] stowing."
stow --adopt -S --dotfiles .
echo "[STOW] done."
git status
