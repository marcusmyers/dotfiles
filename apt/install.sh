#!/usr/bin/env bash

set -euo pipefail

sudo apt-get update
sudo apt-get install -y \
    bat \
    composer \
    curl \
    fontconfig \
    git \
    gnupg \
    neovim \
    nodejs \
    npm \
    php-cli \
    php-sqlite3 \
    stow \
    zsh zsh-autosuggestions zsh-syntax-highlighting unzip

# Ubuntu/Debian sometimes install bat as `batcat`.
if ! command -v bat >/dev/null 2>&1 && command -v batcat >/dev/null 2>&1; then
    mkdir -p "$HOME/.local/bin"
    ln -sfn "$(command -v batcat)" "$HOME/.local/bin/bat"
fi
