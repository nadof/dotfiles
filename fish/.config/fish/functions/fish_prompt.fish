function fish_prompt
    set_color green
    printf '%s' $USER (prompt_pwd)
    set_color normal
    printf ' %s > ' (prompt_pwd)
end
