#!/bin/bash

# install.sh - Setup dotfiles using GNU Stow
# Usage: ./install.sh [package1 package2 ...]
# If no packages specified, installs all packages

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Get the directory where this script is located
DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Default packages to install (add more as you create them)
DEFAULT_PACKAGES=(
    "gemini-cli"
)

# Check if stow is installed
if ! command -v stow &> /dev/null; then
    echo -e "${RED}Error: GNU Stow is not installed.${NC}"
    echo "Install it with:"
    echo "  Mac:    brew install stow"
    echo "  Ubuntu: sudo apt install stow"
    echo "  Arch:   sudo pacman -S stow"
    exit 1
fi

# Determine which packages to install
if [ $# -eq 0 ]; then
    PACKAGES=("${DEFAULT_PACKAGES[@]}")
else
    PACKAGES=("$@")
fi

echo -e "${GREEN}🚀 Installing dotfiles...${NC}"
echo "   Directory: $DOTFILES_DIR"
echo ""

cd "$DOTFILES_DIR"

for package in "${PACKAGES[@]}"; do
    if [ -d "$package" ]; then
        echo -e "${YELLOW}📦 Stowing $package...${NC}"
        # Remove existing symlinks first, then create new ones
        stow -D "$package" 2>/dev/null || true
        stow "$package"
        echo -e "${GREEN}   ✓ $package installed${NC}"
    else
        echo -e "${RED}   ✗ Package '$package' not found, skipping${NC}"
    fi
done

echo ""
echo -e "${GREEN}🎉 Done! Dotfiles installed successfully.${NC}"
