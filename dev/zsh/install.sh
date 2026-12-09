#!/bin/zsh

# --unattended: don't start a new zsh at the end, which would pause install.sh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
PLUGINS=${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins
[ -d $PLUGINS/zsh-autosuggestions ] || git clone https://github.com/zsh-users/zsh-autosuggestions $PLUGINS/zsh-autosuggestions
[ -d $PLUGINS/zsh-syntax-highlighting ] || git clone https://github.com/zsh-users/zsh-syntax-highlighting.git $PLUGINS/zsh-syntax-highlighting

rm -rf $HOME/.zshrc
cp ./dev/zsh/.zshrc $HOME/.zshrc

rm -rf $HOME/.zshenv
cp ./dev/zsh/.zshenv $HOME/.zshenv

rm -rf $HOME/.oh-my-zsh/themes/albino.zsh-theme
cp ./dev/zsh/albino.zsh-theme $HOME/.oh-my-zsh/themes/albino.zsh-theme

rm -rf $HOME/.hushlogin
touch $HOME/.hushlogin

source $HOME/.zshrc
