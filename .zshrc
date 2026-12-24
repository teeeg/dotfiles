# History
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS

# Emacs keys (zsh switches to vi mode when EDITOR is vim-like)
bindkey -e

# Source config
source ~/.zenv
source ~/.zaliases

# Completions (cached, full rebuild at most once a day)
autoload -Uz compinit
fpath=(~/.zsh/completions $fpath)
() {
  setopt local_options extended_glob
  local fresh=(~/.zcompdump(N.mh-24))
  if (( $#fresh )); then
    compinit -C
  else
    compinit
  fi
}
zstyle ':completion:*' menu select

# Init tools (each is optional)
command -v starship >/dev/null && eval "$(starship init zsh)"
command -v fzf >/dev/null && source <(fzf --zsh 2>/dev/null)
command -v uv >/dev/null && eval "$(uv generate-shell-completion zsh)"
