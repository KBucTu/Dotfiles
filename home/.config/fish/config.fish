if status is-interactive
    fastfetch --config none --structure OS:WM:Terminal:Colors
    set -g fish_greeting ""
    alias ls lsd
    alias lt "ls --tree"
    alias la "ls -a"
    alias lla "ls -la"
    alias cat bat
end
set -gx WINIT_UNIX_BACKEND x11

zoxide init fish | source
