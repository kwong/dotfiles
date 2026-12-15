# ---------------------------------------------------------------------------
# Environment & PATH
# ---------------------------------------------------------------------------
typeset -U path PATH   # keep PATH entries unique

unset LSCOLORS
export CLICOLOR=1

if [[ -f "$HOME/.local/bin/env" ]]; then
  . "$HOME/.local/bin/env"
elif [[ -d "$HOME/.local/bin" ]]; then
  path=("$HOME/.local/bin" $path)
fi

# ---------------------------------------------------------------------------
# History
# ---------------------------------------------------------------------------
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000
setopt share_history hist_ignore_all_dups hist_ignore_space extended_history

# ---------------------------------------------------------------------------
# Options
# ---------------------------------------------------------------------------
setopt autocd

# ---------------------------------------------------------------------------
# Completion (cached; rebuild compdump at most once per 24h)
# ---------------------------------------------------------------------------
autoload -Uz compinit
() {
  setopt local_options extended_glob
  local dump="${ZDOTDIR:-$HOME}/.zcompdump"
  local -a stale=("$dump"(#qN.mh+24))
  if [[ ! -f "$dump" || ${#stale} -gt 0 ]]; then
    compinit
  else
    compinit -C
  fi
}
zstyle ':completion:*' menu select
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path ~/.zsh/cache
zstyle ':completion:*' accept-exact '*(N)'
_comp_options+=(globdots)

# ---------------------------------------------------------------------------
# Prompt (git branch via vcs_info)
# ---------------------------------------------------------------------------
autoload -Uz vcs_info add-zsh-hook
zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:git*' formats "[%b]"
add-zsh-hook precmd vcs_info
setopt prompt_subst

PROMPT=' %F{156}%3~%f %F{120}${vcs_info_msg_0_}%f '
RPROMPT='%F{157}%T%f'
# eval "$(starship init zsh)"

# ---------------------------------------------------------------------------
# Core Aliases
# ---------------------------------------------------------------------------
# navigation
alias ..='cd ..'
alias ...='cd ../..'
alias -- -='cd -'

# files
alias ll='ls -lah'
alias la='ls -A'
alias lt='ls -laht'

# safety nets (prompt before overwrite/delete)
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'

# ---------------------------------------------------------------------------
# Tool & Plugin Modules
# ---------------------------------------------------------------------------
for _zsh_conf in "${0:A:h}/conf.d/"*.zsh(N); do
  source "$_zsh_conf"
done
unset _zsh_conf
