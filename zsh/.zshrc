[[ $- == *i* ]] && fastfetch

# Оформление автодополнения и подсветки Zsh (Typhoeus / Noctalia)
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=#43495c"
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Инициализация промпта Starship
eval "$(starship init zsh)"

# Сворачивание предыдущего промпта в одну строку (Transient Prompt)
zle-line-init() {
    emulate -L zsh
    [[ $CONTEXT == start ]] || return 0
    PROMPT="$(starship prompt --terminal-width="$COLUMNS" --keymap="${KEYMAP:-}" --status="$STARSHIP_CMD_STATUS" --pipestatus="${STARSHIP_PIPE_STATUS[*]}" --cmd-duration="${STARSHIP_DURATION:-}" --jobs="$STARSHIP_JOBS_COUNT")"
    zle reset-prompt
}
zle -N zle-line-init

zle-line-finish() {
    PROMPT="%F{#5ec7c7}◈%f "
    RPROMPT=""
    zle reset-prompt
}
zle -N zle-line-finish

TRAPINT() {
    zle && zle-line-finish
    return $(( 128 + $1 ))
}
