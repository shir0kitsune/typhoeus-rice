fastfetch() {
    local logo_offset=37
    local box_w=$(( COLUMNS - logo_offset ))
    (( box_w < 54 )) && box_w=54

    local l1=$(( box_w - 25 ))
    local l2=$(( box_w - 28 ))
    local l3=$(( box_w - 2 ))

    local d1=$(printf '─%.0s' {1..$l1})
    local d2=$(printf '─%.0s' {1..$l2})
    local d3=$(printf '─%.0s' {1..$l3})

    local tmp_cfg="/tmp/ff_typhoeus_${UID}.jsonc"
    sed \
        -e "s/{D1}/$d1/g" \
        -e "s/{D2}/$d2/g" \
        -e "s/{D3}/$d3/g" \
        ~/.config/fastfetch/config.jsonc > "$tmp_cfg"

    command fastfetch --config "$tmp_cfg" "$@"
}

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
