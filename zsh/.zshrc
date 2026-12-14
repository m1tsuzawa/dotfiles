#
# .zshrc is sourced in interactive shells.
# It should contain commands to set up aliases,
# functions, options, key bindings, etc.
#

autoload -U compinit
compinit

#allow tab completion in the middle of a word
setopt COMPLETE_IN_WORD

## keep background processes at full speed
#setopt NOBGNICE
## restart running processes on exit
#setopt HUP

## history
#setopt APPEND_HISTORY
## for sharing history between zsh processes
#setopt INC_APPEND_HISTORY
#setopt SHARE_HISTORY

## never ever beep ever
#setopt NO_BEEP

## automatically decide when to page a list of completions
#LISTMAX=0

## disable mail checking
#MAILCHECK=0

# autoload -U colors
#colors
# ========================================
# Default Ultramarine zsh Config
# ========================================

# Initialize Starship
eval "$(starship init zsh)"

source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh

source /usr/share/fzf/shell/key-bindings.zsh

# Ctrl + Arrow keybindings
bindkey "^[[1;5D" backward-word
bindkey "^[[1;5C" forward-word

# Ctrl + Backspace/Delete Keybindings
bindkey '^H' backward-kill-word
bindkey '^[[3;5~' kill-word

# Delete / Alt + Delete Keybindings
bindkey "^[[3~" delete-char
bindkey '^[[3;3~' kill-word

# Home/End Keybindings
bindkey '^[[H' beginning-of-line
bindkey '^[[F' end-of-line
bindkey '^[[1~' beginning-of-line
bindkey '^[[4~' end-of-line

HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt autocd

# Allow Bash-style globbing
unsetopt nomatch

# Search history using current input as a prefix
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[OA' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
bindkey '^[OB' down-line-or-beginning-search

# Ctrl+Z to undo
bindkey '^Z' undo
# Alt+Z to redo
bindkey '^[z' redo

# Case-insensitive completion
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'

# Colored completion lists
zstyle ':completion:*' list-colors "${(@s.:.)LS_COLORS}"

# Ctrl+Arrows/Backspace/Delete stop at punctuation like Bash
autoload -U select-word-style
select-word-style bash

# ========================================
# End of Default Config
# ========================================
export PF_INFO="ascii title os host kernel uptime pkgs memory"
export PF_ASCII="Linux"

export PATH=$PATH:/home/bonito/.spicetify
setopt INTERACTIVE_COMMENTS
unset SSH_ASKPASS GIT_ASKPASS
