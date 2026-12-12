PROMPT='%F{green}%n@%m%f %F{blue}%~%f $ '
setopt PROMPT_SUBST

bindkey -v

# set default editor
export EDITOR=vi
command -v nvim &>/dev/null && export EDITOR=nvim

alias vim=$EDITOR
alias mutt=neomutt

bindkey fd vi-cmd-mode

export PATH="$HOME/.local/bin:$PATH"

if [ -e /opt/nvim-linux-x86_x64/bin/nvim ]; then
  export PATH="/opt/nvim-linux-x86_64/bin:$PATH"
fi

export TERM=xterm-256color

export PATH=~/.node_modules/bin:$PATH
export PATH=~/go/bin:$PATH
export PATH="/opt/homebrew/opt/postgresql@18/bin:$PATH"
export PATH="/opt/homebrew/opt/libpq/bin:$PATH"
export PATH="$HOME/.bun/bin:$PATH"

export HISTFILE=~/.zsh_history
HISTSIZE=500000
SAVEHIST=500000
setopt EXTENDED_HISTORY          # Write the history file in the ':start:elapsed;command' format.
setopt HIST_EXPIRE_DUPS_FIRST    # Expire a duplicate event first when trimming history.
setopt HIST_FIND_NO_DUPS         # Do not display a previously found event.
setopt HIST_IGNORE_ALL_DUPS      # Delete an old recorded event if a new event is a duplicate.
setopt HIST_IGNORE_DUPS          # Do not record an event that was just recorded again.
setopt HIST_IGNORE_SPACE         # Do not record an event starting with a space.
setopt HIST_SAVE_NO_DUPS         # Do not write a duplicate event to the history file.
setopt SHARE_HISTORY             # Share history between all sessions.

alias icat="kitten icat"

export GPG_TTY=$(tty)

[[ -f ~/.env_vars ]] && source ~/.env_vars
command -v direnv && eval "$(direnv hook zsh)"

export BROWSER=firefox

# start XFCE instead of dwm (see ~/.xinitrc)
alias sx-xfce="startx ~/.xinitrc xfce"
export NTFY_TOPIC="sal_5678cl_65rn"
export PATH="$HOME/Library/Android/sdk/platform-tools:$PATH"
export ANDROID_HOME="$HOME/Library/Android/sdk"
