# Keep secrets outside the dotfiles repository.
export PASSWORD_STORE_DIR="$HOME/.password-store"
export PASSWORD_STORE_CLIP_TIME=15
export PASSWORD_STORE_GENERATED_LENGTH=24
export PASSWORD_STORE_ENABLE_EXTENSIONS=false
if [[ -t 0 ]]; then
    export GPG_TTY="$(tty)"
fi
