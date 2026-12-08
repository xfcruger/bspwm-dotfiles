#!/bin/bash
set -euo pipefail

# Pacman Packages
PACKAGESPACMAN=(
    "bspwm"
    "sxhkd"
    "rofi"
    "udiskie"
    "udisks2"
    "polybar"
    "dunst"
    "kitty"
    "maim"
    "feh"
    "xclip"
    "fastfetch"
    "xorg-xsetroot"
    "xorg-xrandr"
    "xorg-xinit"
    "xorg-server"
    "base-devel"
    "ly"
)

# Pacman Update
echo "Update pacman..."
sudo pacman -Syu --noconfirm

# Pacman Install
echo "Installing utilities..."
for package in "${PACKAGESPACMAN[@]}"; do
    echo "Installing $package..."
    if sudo pacman -S --noconfirm --needed "$package"; then
        echo "✓ $package installed"
    else
        echo "✗ Error while installing $package"
    fi
done
