# History
HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.zsh_history

ZSH_HIGHLIGHT_STYLES[path]='none'
ZSH_HIGHLIGHT_STYLES[precommand]='fg=green'

# Better completion
autoload -Uz compinit
compinit

# Case-insensitive completion
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

# Enable colors
autoload -U colors && colors

# Promt
autoload -Uz vcs_info
precmd() { vcs_info }
setopt prompt_subst

zstyle ':vcs_info:git:*' formats 'on %b'
zstyle ':vcs_info:*' enable git

#PROMPT='%F{blue}%~%F{green}${vcs_info_msg_0_}%f %F{yellow}❯%f '  #    ~/projects/myapp ❯

#PROMPT='%F{black}%K{blue} %~ %k%f %F{white}%K{green} ${vcs_info_msg_0_} %k%f ❯ '    #  myapp  main  ❯

#PROMPT='%F{green}%n@%m%f:%F{blue}%~%f ${vcs_info_msg_0_} ❯ ' #  alice@laptop:~/myapp main ❯

#PROMPT=$'%F{blue}%~%f %F{green}${vcs_info_msg_0_}%f\n%F{yellow}❯%f '   #  ~/projects/myapp main
                                                                       #   ❯

#PROMPT='%F{magenta}➜%f %F{cyan}%~%f %F{green}${vcs_info_msg_0_}%f '    #   ➜ ~/myapp main

#PROMPT='󰣇 %F{blue}%~%f %F{yellow} ${vcs_info_msg_0_}%f %F{green}❯%f '  #  󰣇 ~/myapp  main ❯

#PROMPT='%F{green}%n@%m%f %F{blue}%1~%f %F{magenta}${vcs_info_msg_0_}%f $ '    #    john@macbook repo main $

#PROMPT='$ '
#PROMPT='%F{76}❯%f %F{39}%~%f %F{214}${vcs_info_msg_0_}%f '    #   ❯ ~/workspace main


#PROMPT='%F{201}◢%f %F{45}%~%f %F{226}${vcs_info_msg_0_}%f %F{201}◣%f '    #   ◢ ~/project main ◣

PROMPT='%F{yellow}%1~%F{76}${vcs_info_msg_0_} ❯ '  #   app main ❯

#PROMPT='%F{blue}❯%f '  #  ❯

#PROMPT='%F{39}⎈%f%F{33}% %F{76}${vcs_info_msg_0_}%f %F{39}❯%f '   #  ⎈ ~/infra main ❯

alias ll='ls -lah'
alias la='ls -A'
alias gs='git status'
alias gc='git commit'
alias gp='git push'
alias rebuild='sudo nixos-rebuild switch'
alias etc='sudo nano /etc/nixos/configuration.nix'
alias gen='sudo nix-env --list-generations --profile /nix/var/nix/profiles/system'
alias del='sudo nix-collect-garbage -d'
alias nix='sudo nixos-rebuild switch --flake /etc/nixos#nixos'

if [[ "$(tty)" == "/dev/tty1" && -z "$WAYLAND_DISPLAY" ]]; then
    exec start-hyprland
fi

