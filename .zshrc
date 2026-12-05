# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# zshell plugins
[[ -d ~/plugins/powerlevel10k ]] && source ~/plugins/powerlevel10k/powerlevel10k.zsh-theme
[[ -d ~/plugins/zsh-autosuggestions ]] && source ~/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
[[ -d ~/plugins/zsh-syntax-highlighting ]] && source ~/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Keep 1000 lines of history within the shell and save it to ~/.zsh_history:
HISTSIZE=1000
SAVEHIST=1000
HISTFILE=~/.zsh_history

# zshell options
setopt share_history
setopt hist_expire_dups_first
setopt hist_ignore_dups
setopt hist_verify

# keybinds
bindkey "^[[A" history-search-backward
bindkey "^[[B" history-search-forward

# alias
alias ls='ls --color=auto'

# extra paths and alias
typeset -U path PATH
export PATH=$HOME/go/bin:$PATH
export NPM_CONFIG_PREFIX=~/.npm
export PATH=$HOME/.npm/bin:$PATH

if [[ "$OSTYPE" == "linux-gnu"* ]]; then
  # Enable homebrew if installed
  if [ -f "/home/linuxbrew/.linuxbrew/bin/brew" ]; then
    eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
  fi
  # Set vim as default editor
  export EDITOR=vim

  # bazzite alias for fastfetch
  alias fastfetch='/usr/bin/fastfetch --color $(/usr/libexec/bazzite-bling-fastfetch) -c /usr/share/ublue-os/bazzite/fastfetch.jsonc' /usr/bin/fastfetch

  # bindkeys
  bindkey "^[[1;3D" backward-word
  bindkey "^[[1;3C" forward-word
else
  export PATH=$HOME/.local/bin:$PATH
fi

# enable fzf in the shell
if command -v fzf >/dev/null 2>&1; then
  source <(fzf --zsh)
fi

# initialize compinit for zsh
autoload -Uz compinit && compinit
