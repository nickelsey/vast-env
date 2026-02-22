#!/usr/bin/env bash

apt-get update
export DEBIAN_FRONTEND=noninteractive
apt-get install -y --no-install-recommends software-properties-common zsh curl git openssh-client zip unzip
ARCH=$(uname -m)
if [ "$ARCH" = "aarch64" ]; then
  NVIM_ARCH="nvim-linux-arm64"
else
  NVIM_ARCH="nvim-linux-x86_64"
fi
curl -LO "https://github.com/neovim/neovim/releases/latest/download/${NVIM_ARCH}.tar.gz"
rm -rf "/opt/${NVIM_ARCH}"
tar -C /opt -xzf "${NVIM_ARCH}.tar.gz"
ln -sf "/opt/${NVIM_ARCH}/bin/nvim" /usr/local/bin/nvim
chsh -s $(which zsh)

ssh-keyscan github.com > ~/.ssh/known_hosts
git clone https://github.com/nickelsey/config.git ~/.config
cp ~/.config/zshrc ~/.zshrc
mkdir -p ~/.config/zsh/oh-my-zsh
export ZSH=~/.config/zsh/oh-my-zsh
mkdir -p $ZSH
if [[ -d "$ZSH/.git" ]]; then
  git -C "$ZSH" pull --ff-only
else
  git clone --depth=1 https://github.com/ohmyzsh/ohmyzsh.git "$ZSH"
fi

git clone https://github.com/zsh-users/zsh-autosuggestions ~/.config/zsh/oh-my-zsh/custom/plugins/zsh-autosuggestions
git clone https://github.com/zsh-users/zsh-syntax-highlighting ~/.config/zsh/oh-my-zsh/custom/plugins/zsh-syntax-highlighting
