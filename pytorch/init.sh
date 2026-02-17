#!/usr/bin/env bash

apt-get update
export DEBIAN_FRONTEND=noninteractive 
apt-get -y --no-install-recommends software-properties-common
add-apt-repository ppa:neovim-ppa/stable
apt-get update
apt-get install -y neovim
