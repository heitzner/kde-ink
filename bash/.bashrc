# Exit immediately if not running interactively
case $- in
    *i*) ;;
      *) return;;
esac

# Set vim as default
export VISUAL="vim"
export EDITOR="$VISUAL"
export SUDO_EDITOR="$VISUAL"

# HISTORY 
export HISTSIZE=10000
export HISTFILESIZE=20000
export HISTCONTROL=ignoreboth:erasedups
export HISTTIMEFORMAT="%F %T  "
export HISTIGNORE="ls:ls *:ll:la:cd:cd *:pwd:exit:clear:history:history *"

# SHELL OPTIONS 
shopt -s checkwinsize
shopt -s globstar
shopt -s autocd
shopt -s cdspell
shopt -s histappend
set -o noclobber

# READLINE & TAB COMPLETION
bind "set completion-ignore-case on"
bind "set completion-map-case on"
bind "set show-all-if-ambiguous on"
bind "set colored-stats on"
bind "set mark-symlinked-directories on"

# Prefix history search 
bind '"\e[A": history-search-backward'
bind '"\e[B": history-search-forward'

# Enable system programmable completion
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

# PROMPT 
PS1='\[\e[0;30;7m\] \h \[\e[0;30m\] \w/$(__git_branch) $ \[\e[0m\]'

# Aliases
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# CUSTOM FUNCTIONS

cd() {
    builtin cd "$@" && ls --color=auto
}

__git_branch() {
  local branch
  branch=$(git symbolic-ref --short HEAD 2>/dev/null) || return
  printf ' (%s)' "$branch"
}

# Nodejs
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
