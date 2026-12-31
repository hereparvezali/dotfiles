HISTFILE=~/.cache/histfile
HISTSIZE=10000
SAVEHIST=10000

setopt autocd beep extendedglob nomatch notify share_history hist_ignore_dups hist_save_no_dups hist_ignore_space inc_append_history


eval "$(zoxide init zsh)"
# fpath=($fpath ~/.local/share/zsh/completions)
autoload -Uz compinit
compinit


bindkey '^[[H' beginning-of-line
bindkey '^[[F' end-of-line


ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'
ZSH_AUTOSUGGEST_STRATEGY=(history completion)

autoload -Uz vcs_info
setopt prompt_subst
zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:git:*' formats '(%b)'
precmd() { vcs_info }
PROMPT='%F{#aaaaaa}%~%f %F{#dddddd}${vcs_info_msg_0_}%f%F{green}%B>%b%f '


zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
export LS_COLORS="di=32:ln=35:so=32:pi=33:ex=31:bd=34;46:cd=34;43:su=30;41:sg=30;46:tw=30;42:ow=30;43"
# export LS_COLORS="di=34:ln=35:so=32:pi=33:ex=31:bd=34;46:cd=34;43:su=30;41:sg=30;46:tw=30;42:ow=30;43"
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu select


# zsh-syntax-highlighting
if [[ -f /usr/share/zsh/plugins/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh ]]; then
    source /usr/share/zsh/plugins/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh
fi
    
# zsh-autosuggestions
if [[ -f /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
    source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
fi

alias cd='z'
alias ls='ls --color=auto'


export PATH="$PATH:$HOME/.cargo/bin"
export PATH="$PATH:$HOME/.local/bin"
export PATH="$PATH:$HOME/.local/lib/Android/Sdk/cmdline-tools/latest/bin"
export PATH="$PATH:$HOME/.local/lib/Android/Sdk/platform-tools"
export PATH="$PATH:$HOME/.local/share/android-studio/bin"
export ANDROID_HOME=$HOME/.local/lib/Android/Sdk
export JAVA_HOME=$HOME/.local/share/android-studio/jbr
