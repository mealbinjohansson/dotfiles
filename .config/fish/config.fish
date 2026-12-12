set -gx EDITOR nvim
set -gx VISUAL nvim

if status is-interactive
    set -g fish_greeting

    if command -q eza
        alias ls 'eza -l'
    end

    alias dotfiles 'git --git-dir="$HOME/.dotfiles/" --work-tree="$HOME"'
end
