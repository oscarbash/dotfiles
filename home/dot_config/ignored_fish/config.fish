set -g fish_greeting
fish_add_path --path --append ~/.local/bin ~/.cargo/bin
set -gx EDITOR hx
set -gx LESS '--raw-control-chars --use-color -Dd+r$Du+b$'
set -gx MANROFFOPT '-P -c'
set -gx SUDO_PROMPT "$(tput setab 1 setaf 7 bold)""[sudo]""$(tput sgr0) $(tput setaf 6)password for$(tput sgr0) $(tput setaf 5)%p$(tput sgr0): "

if status is-interactive
    if test "$TERM" = linux; and not set -q ZELLIJ
        zellij attach --create (path basename (tty))
    end

    fish_config theme choose catppuccin-mocha
    set -g fish_key_bindings fish_vi_key_bindings

    function fish_user_key_bindings
        fish_default_key_bindings --mode insert
        fish_vi_key_bindings --no-erase insert
        bind -M insert \cn down-or-search
    end

    set fish_cursor_default block blink
    set fish_cursor_insert line blink
    set fish_cursor_replace_one underscore blink
    set fish_cursor_replace underscore blink
    set fish_cursor_visual block

    function yy
        set tmp (mktemp -t "yazi-cwd.XXXXXX")
        yazi $argv --cwd-file="$tmp"
        if set cwd (cat -- "$tmp"); and [ -n "$cwd" ]; and [ "$cwd" != "$PWD" ]
            cd -- "$cwd"
        end
        command rm -f -- "$tmp"
    end

    alias cz=chezmoi

    alias cp="cp --interactive --recursive --verbose"
    alias ln="ln --interactive --verbose"
    alias mv="mv --interactive --verbose"
    alias mkdir="mkdir --parents --verbose"
    alias rm="rm --interactive=once --verbose"
    alias trash="trash --verbose"

    alias cat="bat"
    alias info="info --vi-keys"
    alias ls="eza --icons --all --header"
    alias neofetch="echo neofetch: aliased to fastfetch; echo; fastfetch"
    alias plz="sudo"
    alias lg="lazygit"

    abbr -a b --function projectdo_build
    abbr -a r --function projectdo_run
    abbr -a t --function projectdo_test
    abbr -a p --function projectdo_tool

    abbr helix hx
    abbr zeditor zed

    abbr :q! exit
    abbr :q exit

    abbr cd.. cd ../

    starship init fish | source

    zoxide init fish | source
end
