#!/usr/bin/env bash

DOTFILES="$HOME/.dotfiles"

link() {
    local src=$1
    local dest=$2

    if [ -e "$dest" ] || [ -L "$dest" ]; then
        echo "Existing file found. Backing up $dest → $dest.bak"
        mv "$dest" "$dest.bak"
    fi

    echo "Linking $src → $dest"
    ln -s "$src" "$dest"
}

link "$DOTFILES/fish/config.fish" "$HOME/.config/fish/config.fish"

link "$DOTFILES/kitty/kitty.conf" "$HOME/.config/kitty/kitty.conf"

link "$DOTFILES/starship.toml" "$HOME/.config/starship.toml"

link "$DOTFILES/fastfetch/config.jsonc" "$HOME/.config/fastfetch/config.jsonc"

dconf load /org/gnome/desktop/wm/keybindings/ < "$DOTFILES/gnome/keybindings.conf"

echo "Restore completed"
