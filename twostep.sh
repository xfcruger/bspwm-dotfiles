#!/bin/bash
set -euo pipefail

# Info
echo "Paru helper needed"
echo "Install from git or pacman"
echo "p = pacman g = git"
read -r -p "Continue? (p/g): " ans

PACKAGESPACMAN=(
    "paru"
)

# Git paru
if [[ "$ans" == "g" ]]; then
    echo "Script will install paru from git"
    echo "Installing paru..."
    sudo pacman -S --needed --noconfirm base-devel git
    git clone https://aur.archlinux.org/paru.git
    cd paru || exit 1
    makepkg -si
    cd .. || exit 1
# Pacman paru
elif [[ "$ans" == "p" ]]; then
    echo "Script will install paru from pacman"
    for package in "${PACKAGESPACMAN[@]}"; do
        echo "Installing $package..."
        if sudo pacman -S "$package" --noconfirm --needed; then
            echo "✓ $package installed"
        else
            echo "✗ Error while installing $package"
        fi
    done
else
    echo "Invalid option: $ans"
    exit 1
fi

# Paru Packages
echo "Install picom-ftlabs-git and helium-browser-bin"
PACKAGESPARU=(
    "picom-ftlabs-git"
    "helium-browser-bin"
)

# Paru Update
echo "Update paru..."
paru -Syu --noconfirm

# Paru Install
for package in "${PACKAGESPARU[@]}"; do
    echo "Installing $package..."
    if paru -S "$package" --noconfirm --needed; then
        echo "✓ $package installed"
    else
        echo "✗ Error while installing $package"
    fi
done

# Copy wallpaper
echo "Copy wallpaper.."
mkdir -p "$HOME/.wallpapers/"
cp -v wall.jpg "$HOME/.wallpapers/"

# Copy fish config
echo "Copy fish config..."
sudo cp -r -v cachyos-fish-config /usr/share/

# Copy dotfiles
echo "Copy dotfiles..."
mkdir -p "$HOME/.config/"
cp -r -v bspwm dunst kitty picom polybar rofi sxhkd fastfetch "$HOME/.config/"

# Set permissions
echo "Set +x permissions..."
chmod -v +x "$HOME/.config/bspwm/bspwmrc"
chmod -v +x "$HOME/.config/sxhkd/sxhkdrc"
echo "✓ All set!"
