#!/usr/bin/env sh

# Runs before the packages script (scripts run in name order), which needs paru for AUR packages.

set -eu

command -v paru >/dev/null && exit 0

sudo pacman --sync --needed --noconfirm base-devel git
dir=$(mktemp --directory)
git clone --depth=1 https://aur.archlinux.org/paru-bin.git "$dir"
(cd "$dir" && makepkg --syncdeps --install --noconfirm)
rm --recursive --force "$dir"
