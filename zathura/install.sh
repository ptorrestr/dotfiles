#!/usr/bin/env bash

    
SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
CONFIG_DIR=$HOME/.config/zathura
BIN_DIR=$HOME/.local/bin
THEMES_DIR=$HOME/.local/share/themes

mkdir -p $CONFIG_DIR
mkdir -p $BIN_DIR
mkdir -p $THEMES_DIR

ln -s $SCRIPT_DIR/zathurarc $CONFIG_DIR/zathurarc
ln -s $SCRIPT_DIR/zathura-annotate $BIN_DIR/zathura-annotate
ln -s $SCRIPT_DIR/zathura.theme $CONFIG_DIR/zathura.theme

