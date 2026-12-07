bindkey -v

zstyle ':completion:*' menu select

bindkey '^R' history-incremental-search-backward
bindkey '^[[Z' reverse-menu-complete

## history stuff ##
HISTFILE="${ZDOTDIR}/.zsh_history"
HISTSIZE=5000
SAVEHIST=5000

setopt SHARE_HISTORY
setopt EXTENDED_HISTORY 
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS 
setopt HIST_SAVE_NO_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_VERIFY
setopt HIST_REDUCE_BLANKS

## aliases ##
alias niri-cfg="nvim ~/.config/niri/config.kdl"
alias nvim-cfg="cd ~/.config/nvim && nvim ."
alias dotfiles="git --git-dir=$HOME/.config/.dotfiles.git --work-tree=$HOME/.config"
alias ls="ls --color=auto -F"
alias ll="ls --color=auto -lahF"
alias grep="grep --color=auto"

## plugins ##
source ${ZDOTDIR}/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh  # needs to be sourced last

