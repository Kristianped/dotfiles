#!/usr/bin/env bash

source "$DOTFILES/bootstrap"

info "Installing scripts"
# Create the folder for the scripts
mkdir -p "$XDG_BIN_HOME"

# Remove broken symlinks
info "Removing broken symlinks"
remove_broken_symlinks "$XDG_BIN_HOME"

# Symlink every script-file into the scripts-folder
info "Symlinking every script inside $DOTFILES/scripts"
ln -sf "$DOTFILES"/scripts/* "$XDG_BIN_HOME/"

# Symlink the update-script
info "Symlinking the update-script for dotfiles"
ln -sf "$DOTFILES"/update.sh "$XDG_BIN_HOME"/update-dotfiles

success "Scripts installed"