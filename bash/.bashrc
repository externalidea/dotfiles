#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'

PS1='[\u@\h \W]\$ '
eval "$(starship init bash)"
alias spotify='flatpak run com.spotify.Client'
#openrgb --profile rgb_breathing
run() {
    local cmd="$1"
    shift

    # Если для команды есть алиас — берём его чистое значение из BASH_ALIASES
    if [[ -n "${BASH_ALIASES[$cmd]}" ]]; then
        cmd="${BASH_ALIASES[$cmd]}"
    fi

    # Если переданы доп. аргументы — добавляем их, если нет — передаём чистую команду
    if [[ $# -gt 0 ]]; then
        hyprctl dispatch "hl.dsp.exec_cmd('$cmd $*')" >/dev/null
    else
        hyprctl dispatch "hl.dsp.exec_cmd('$cmd')" >/dev/null
    fi
}
clear

export SSL_CERT_DIR="$HOME/.aspnet/dev-certs/trust:/etc/ssl/certs"
source /usr/share/nvm/init-nvm.sh
