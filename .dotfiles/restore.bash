#!/bin/bash
# ~/.local/bin/init-env-dotfiles.sh

sudo pacman -S --needed base-devel git openssh

git clone --bare git@github.com:stephenk-dev/dotfiles $HOME/.dotfiles
function config {
   /usr/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME $@
}

config checkout --force
config config status.showUntrackedFiles no

## Download major packages
sudo pacman -S --needed \
	flatpak \
	steam \
	nvim \
	yazi \
	atuin \
	fastfetch \
	fish \
	btop \
	kitty \
	noctalia \
	sddm \
	libreoffice \
  luciole \
	lazygit \
	qt6ct \
	qt5ct \
	os-prober \
	papers \
	pastel \
	gwenview \
	ttf-jetbrains-mono \
	ttf-jetbrains-mono-nerd \
	mpv \
	umbriel \
	matugen \
	ripgrep \
	fd \
	fzf \
	gcc \
	make \
	nodejs \ 
	npm \
	ffmpeg \
	7zip \
	jq \
	poppler \
	imagemagick \
	zoxide \
	chafa

## Downloading yay
git clone https://aur.archlinux.org/yay.git
cd yay
makepkg -si

yay -S --needed \
	oh-my-posh \
	zen-browser \
	vesktop-bin \
	sddm-silent-theme \
	cliamp \
	millennium
