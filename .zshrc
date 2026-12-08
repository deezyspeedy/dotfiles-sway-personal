export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="bira"

plugins=(
    git
    zsh-autosuggestions
    zsh-syntax-highlighting
)

source $ZSH/oh-my-zsh.sh

neofetch

# lsd
alias ls='lsd'
alias l='ls -l'
alias la='ls -a'
alias lla='ls -la'
alias lt='ls --tree'

alias ydm='youtube-dlp-music'
youtube-dlp-music() {
    if [[ $# -eq 0 ]]; then
        echo "Usage: ydm URL [URL ...]"
        return 1
    fi
    for url in "$@"; do
        yt-dlp \
            --no-playlist \
            -f "bestaudio/best" \
            -x \
            --audio-format opus \
            --audio-quality 0 \
            -o "$HOME/Music/audio/%(title)s [%(id)s].%(ext)s" \
            "$url"
    done
}
# paths
export PATH="$(npm prefix -g)/bin:$HOME/bin:/usr/local/bin:$HOME/.local/bin:$PATH"
export XDG_DATA_DIRS="$HOME/.local/share/flatpak/exports/share:/var/lib/flatpak/exports/share:$XDG_DATA_DIRS"

. "/home/deezy/.deno/env"
source /home/deezy/.config/broot/launcher/bash/br

airstrike() {
    if [[ "$1" == "tiki" && "$2" == "tiki" ]]; then
        echo "Tiki tiki aura too big to airstrike"
    else
        echo "sending airstrike to $*..."
    fi
}
