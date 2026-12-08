#!/usr/bin/env bash

source "$DOTFILES/bootstrap"

TOOLBOX_HOME=${TOOLBOX_HOME:-$XDG_DATA_HOME/JetBrains/Toolbox}
TOOLBOX_CONFIG=${TOOLBOX_CONFIG:-$XDG_CONFIG_HOME/JetBrains}
TOOLBOX_CACHE=${TOOLBOX_CACHE:-$XDG_CACHE_HOME/JetBrains}

_check_toolbox() {
  local bin_folder bin_file
  bin_folder=$TOOLBOX_HOME/bin
  bin_file=$bin_folder/jetbrains-toolbox

  if [[ -d $TOOLBOX_HOME && -d $bin_folder && -f $bin_file ]]; then
    return 0
  fi
  return 1
}

_install_latest() {
  local archive_url toolbox_archive

  # Remove the directories
  [[ -d $TOOLBOX_HOME ]] && rm -rf "$TOOLBOX_HOME"
  [[ -d $TOOLBOX_CONFIG ]] && rm -rf "$TOOLBOX_CONFIG"
  [[ -d $TOOLBOX_CACHE ]] && rm -rf "$TOOLBOX_CACHE"

  # get the latest tarball from jetbrains
  archive_url=$(curl -s 'https://data.services.jetbrains.com/products/releases?code=TBA&latest=true&type=release' | grep -Po '"linux":.*?[^\\]",' | awk -F ':' '{print $3,":"$4}'| sed 's/[", ]//g')

  # download the latest tarball
  toolbox_archive=$(download -o -f=toolbox.tar.gz "$archive_url")

  # extract the archive into the toolbox home folder
  extract -r -d -dn="$TOOLBOX_HOME" "$toolbox_archive"

  # If the directory TOOLBOX_HOME is not present, something went wrong
  [[ -d $TOOLBOX_HOME ]] || error "Something went wrong when installing the latest toolbox release"

  # Make jetbrains-toolbox runnable
  chmod 0777 "$TOOLBOX_HOME/bin/jetbrains-toolbox"

  success "JetBrains Toolbox install in '$TOOLBOX_HOME'"
  info "Run the file '$TOOLBOX_HOME/bin/jetbrains-toolbox' to start the application"
}

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  force_install=${FORCE_INSTALL:-0}

  # If toolbox is not installed, then we install it.
  # If toolbox is installed and FORCE_INSTALL is set to true, we also install
  should_install=0
  _check_toolbox || should_install=1
  _check_toolbox && is_true "$force_install" && should_install=1

  if is_true "$should_install"; then
    info "Installing JetBrains Toolbox"
    _install_latest
  else
    info "toolbox already installed"
  fi
fi