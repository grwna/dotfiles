# STARTUP
# eval $(keychain --eval --quiet grwna-rsa) # uncomment this
# Fastfetch on new terminal
alias fastfetch='fastfetch --logo-color-1 "$(shuf -n 1 -e red green yellow blue magenta cyan)"'
if [[ $- == *i* ]]; then
    fastfetch
fi

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
typeset -U path PATH
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# If you come from bash you might have to change your $PATH.
export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="powerlevel10k/powerlevel10k"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
ZSH_CUSTOM=~/Ricing/zsh

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(
#    git
    zoxide
    sudo
    history-substring-search
    extract
    )

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

# ======================================
#               CUSTOM MOD
# ======================================

# VIM
bindkey -v
bindkey -M viins 'kj' vi-cmd-mode
bindkey -M vicmd 'H' vi-first-non-blank
bindkey -M vicmd 'L' vi-end-of-line
bindkey -M visual 'mn' deactivate-region
export KEYTIMEOUT=15

# CUSTOM SCRIPTS
source ~/.scripts/install-log.sh

# CUSTOM FUNCTIONS
source ~/.scripts/functions/functions.rice

# ========================= ALIASES =========================
alias ebs='nvim ~/.zshrc'
alias sbs='source ~/.zshrc'
alias logi='nvim ~/.scripts/dependencies/installed_packages.log'
alias vault='nvimre ~/.home/vault.txt'

alias ghidra='cmd.exe /c "D:\RaFa\Main\Program\aaProgramming Language And Others\Ghidra\ghidra_11.1.2_PUBLIC\ghidraRun.bat"'
alias cghidra='rm ~/File-ghidra/*'

alias pwn-temp='cat ~/Github/random-tools/code-templates/pwn-template.py' # Template for pwntools
alias fuzz-temp='cat ~/Github/random-tools/code-templates/pwn-fuzzy-template.py'
alias shell-temp='cat ~/Github/random-tools/code-templates/pwn-shell-template.s'
alias off-temp='cat ~/Github/random-tools/code-templates/offset-brute-force-pwn.py'

alias python='python3'
alias pyhton='python3'

alias nazi='cat ~/.home/principle.txt'

alias zrm='find . -type f -name "*Zone.Identifier" -print -delete'
alias cpclr='find . -maxdepth 1 -type f ! -name "*.*" -print -delete'
alias rm='rm -i'
alias cls='clear'
alias tks='tmux kill-session'

# application run custom alias
alias lg='lazygit'
alias wex='/mnt/c/Windows/explorer.exe'
alias code='/mnt/d/RaFa/Main/Program/Microsoft\ VS\ Code/bin/code'
alias ff='fastfetch'
alias tmuxp='tmuxp_script'
alias nvimre='nvim --cmd "let g:disable_lsp=1"'
alias bat='batcat'
alias py='python'
alias dk='docker'
# alias egy='antigravity .'
alias oc='opencode'
# alias opencode='RIPGREP_CONFIG_PATH=.rgrc opencode'


# dev work
alias brd='bun run dev'
alias shadd='bunx shadcn@latest add'
alias shinit='bunx shadcn@latest init'
alias cnapp='bunx create-next-app@latest'
alias nrd='npm run dev'
alias aenv='source .venv/bin/activate'

# PERTAMINA
alias airenv="source ~/.airflow-venv/bin/activate"

# ========================= CUSTOM ENV ===========================
export TIMEFMT=$'\nreal\t%E\nuser\t%U\nsys\t%S'

# ========================= CUSTOM SOURCES ===============
source "$HOME/.scripts/sh/autocompletions.zsh"

# ========================= INSTALLATIONS =========================
export PATH="$PATH:/opt/nvim-linux-x86_64/bin"
export PATH=~/.npm-global/bin:$PATH
export ANI_CLI_PLAYER=mpv
export PATH="$PATH:/home/grwna/.scripts/bin"
export PATH="$PATH:/home/grwna/Installed/sonar-scanner/bin/"
export BROWSER=wslview
export CHROME_PATH="/home/grwna/.cache/ms-playwright/chromium-1243/chrome-linux64/chrome"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# bun completions
[ -s "/home/grwna/.bun/_bun" ] && source "/home/grwna/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
export PATH="$PATH:/snap/bin"

# fnm
FNM_PATH="/home/grwna/.local/share/fnm"
export PATH="$FNM_PATH:$PATH"
alias sfnm='eval "$(fnm env --use-on-cd --shell zsh)"'

# tmuxp
export DISABLE_AUTO_TITLE='true'

gem(){
    gemini "@"
    echo "Killing MCP Ports..."
    # drawio
    sudo fuser -k 3333/tcp 2>/dev/null
    # workspace
    sudo fuser -k 8000/tcp 2>/dev/null
}

# GO Installation
export PATH=$PATH:/usr/local/go/bin
export PATH="$PATH:$(go env GOPATH)/bin"
 
# 
export LD_LIBRARY_PATH=/usr/lib/wsl/lib:$LD_LIBRARY_PATH
export PATH=/usr/local/cuda-13/bin:$PATH
export LD_LIBRARY_PATH=/usr/local/cuda-13/lib64:$LD_LIBRARY_PATH


# Added by Antigravity CLI installer
export PATH="/home/grwna/.local/bin:$PATH"
export AIRFLOW_HOME=~/Installed/airflow

# opencode
export PATH=/home/grwna/.opencode/bin:$PATH

[ -f "/home/grwna/.ghcup/env" ] && . "/home/grwna/.ghcup/env" # ghcup-env
