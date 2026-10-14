#!/usr/bin/env bash

set -o errexit

source "$DOTFILES/bootstrap"
source /etc/os-release

OS_DISTRO=$ID
OS_DISTRO_LIKE=${ID_LIKE:-$ID}
OS_DISTRO_ORIGINAL=$OS_DISTRO
OS_VERSION=${BUILD_ID:-${VERSION_ID:-VERSION_CODENAME}}

if [[ $OS_DISTRO_LIKE =~ (ubuntu|debian) ]]; then
  OS_DISTRO="debian"
elif [[ $OS_DISTRO_LIKE =~ (rhel|centos|fedora) ]]; then
  OS_DISTRO="fedora"
fi

# Install and update packages listed in 'install_config'
dot_install packages

# Update all installed packages
case $OS_DISTRO in
  arch) sudo pacman -Syu --noconfirm ;;
  debian) sudo apt upgrade --yes ;;
  fedora) sudo dnf upgrade --assumeyes ;;
  *) warning "Distro not supported. '$OS_DISTRO_ORIGINAL' based on '$OS_DISTRO_LIKE'. Version: '$OS_VERSION'"
esac
