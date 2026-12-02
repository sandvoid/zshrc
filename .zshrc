HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000

setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS
setopt INC_APPEND_HISTORY

# ==========================================
# SHELL OPTIONS
# ==========================================

setopt AUTO_CD
setopt INTERACTIVE_COMMENTS
setopt NO_BEEP
setopt PROMPT_SUBST

# ==========================================
# COMPLETION
# ==========================================

autoload -Uz compinit
compinit

zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' menu select

# ==========================================
# COLORS
# ==========================================

autoload -Uz colors
colors

# ==========================================
# GIT PROMPT
# ==========================================

autoload -Uz vcs_info

zstyle ':vcs_info:git:*' formats '%b'
zstyle ':vcs_info:*' enable git

precmd() {
    vcs_info
}

# ==========================================
# PROMPT
# ==========================================

# ❯ ~/workspace main

PROMPT='%F{76} ❯%f %F{39}%~%f %F{214}${vcs_info_msg_0_}%f '

# ==========================================
# HISTORY SEARCH
# ==========================================

bindkey '^[[A' history-search-backward
bindkey '^[[B' history-search-forward

# ==========================================
# ALIASES
# ==========================================

# Navigation
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias c='clear'
alias home='cd ~'

# Files
alias ls='ls --color=auto'
alias ll='ls -lah'
alias la='ls -A'
alias l='ls -CF'

# Git
alias g='git'
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git log --oneline --graph --decorate'
alias gd='git diff'
alias gco='git checkout'
alias gb='git branch'

# System
alias df='df -h'
alias free='free -h'
alias ports='ss -tulnp'
alias grep='grep --color=auto'
alias riwd='sudo systemctl restart iwd'

# Pacman
alias s='sudo pacman -S'
alias r='sudo pacman -Rns'
alias y='sudo pacman -Syu'

# ==========================================
# ENVIRONMENT
# ==========================================

export EDITOR="nano"
export VISUAL="nano"
export PAGER="less"

export PATH="$HOME/.local/bin:$HOME/bin:$PATH"

# Syntax highlighting styles
typeset -A ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[path]='none'
ZSH_HIGHLIGHT_STYLES[precommand]='fg=green'

# ==========================================
# END
# ==========================================

alias rebuild='sudo nixos-rebuild switch'
alias etc='sudo nano /etc/nixos/configuration.nix'
alias gen='sudo nix-env --list-generations --profile /nix/var/nix/profiles/system'
alias del='sudo nix-collect-garbage -d'
alias nix='sudo nixos-rebuild switch --flake /etc/nixos#nixos'
