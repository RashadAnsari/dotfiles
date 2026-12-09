#!/bin/zsh

brew install --cask ghostty
mkdir -p $HOME/.config/ghostty
rm -f $HOME/.config/ghostty/config $HOME/.config/ghostty/config.ghostty
cp ./apps/config.ghostty $HOME/.config/ghostty/config.ghostty

# Personal
brew install --cask google-chrome
brew install --cask telegram
brew install --cask spotify
brew install --cask nordvpn
brew install --cask tailscale-app
brew install --cask puremac
brew install --cask openmtp
brew install --cask homebrew-app

# MagicBridge
brew tap rashadansari/magicbridge https://github.com/RashadAnsari/MagicBridge
# Homebrew won't load a cask from a third-party tap until you trust it.
brew trust --cask rashadansari/magicbridge/magicbridge
brew install --cask magicbridge

# Coding
brew install --cask visual-studio-code
brew install --cask docker-desktop
brew install --cask intellij-idea
brew install --cask t3-code
