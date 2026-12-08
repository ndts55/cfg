# Environment Variables and PATH
pathmunge() {
    if [[ -d "$1" ]]; then
        case ":${PATH}:" in
        *:"$1":*) ;;
        *)
            if [ "$2" = "after" ]; then
                PATH=$PATH:$1
            else
                PATH=$1:$PATH
            fi
            ;;
        esac
    fi
}

export QT_QPA_PLATFORMTHEME="qt5ct"
export EDITOR=/usr/bin/nvim
export TERM=tmux-256color
export NVIM_LISTEN_ADDRESS=$HOME/.nvimsocket

pathmunge "$HOME/.local/bin"
export PATH
unset pathmunge
