# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# Testing new push.
#
# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

export PATH="/opt/homebrew/opt/libpq/bin:$PATH"
export PATH=$PATH:$HOME/google-cloud-sdk/bin

# ZSH_THEME="robbyrussell"
# ZSH_THEME="half-life"
# ZSH_THEME="zsh2000"

# export ZSH_2000_DISABLE_RVM='true'

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
   source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
# Download Zinit, if it's not there yet
if [ ! -d "$ZINIT_HOME" ]; then
    mkdir -p "$(dirname $ZINIT_HOME)"
    git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

source "${ZINIT_HOME}/zinit.zsh"

zinit light ohmyzsh/ohmyzsh
zinit ice depth=1; zinit light romkatv/powerlevel10k
zinit snippet OMZP::git
zinit snippet OMZP::sudo
zinit snippet OMZP::aws
zinit snippet OMZP::kubectl
zinit snippet OMZP::kubectx
zinit snippet OMZP::rust
zinit snippet OMZP::command-not-found

zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions
zinit light zsh-users/zsh-syntax-highlighting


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
# COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
COMPLETION_WAITING_DOTS="true"

plugins=(
  git
  zsh-autosuggestions
  web-search
  history
  kubectl
  kubectx
)

# TODO: This causes new terminals to always open at `cd`
# Let's pull out dotenvs repo to make sure we are up-to-date
cd ~/Documents/checkouts/svenjr/dotenvs && git pull -qf && cd

# Force git to use our .gitignore file here as global
# TODO: For some reason the symlink does not work
git config --global core.excludesfile ~/Documents/checkouts/svenjr/dotenvs/.gitignore

source $ZSH/oh-my-zsh.sh

# Load local ENVs which will not come to git
if [ -f ~/.env ]; then
    # Load Environment Variables
    set -o allexport; source ~/.env; set +o allexport
fi

export PATH=$PATH:/usr/local/bin:$PATH

# Go path
export PATH=$(go env GOPATH)/bin:$PATH

# This exports the second path homebrew from M1 macs
export PATH="/opt/homebrew/bin:$PATH"

# Set up fzf key binding for fuzzy search
# source <(fzf --zsh)

######################### ALIASES #########################
# Aliases which use secret passwords loaded from .env
alias paasage='~/Documents/checkouts/strava/configuration/mesos/tools/paasage'

alias kx='kubectx'

# Strava
# AWS and kube
alias strava-sso="aws sso login --profile PowerUserAccess-200602884457"
alias strava-login="strava-sso && ~/Documents/checkouts/strava/configuration/mesos/tools/aws-login"

# Passage and Active
alias paasage='~/Documents/checkouts/strava/configuration/mesos/tools/paasage'
alias active-staging='paasage tasks --app-id active/staging/appserver shell'
alias active-prod='paasage tasks --app-id active/prod/appserver shell'

alias cs='cs() { cd ~/Documents/checkouts/strava/"$1" };cs'
alias csv='csv() { cd ~/Documents/checkouts/svenjr/"$1" };csv'

alias gcs='gcs() { cs && git clone https://github.com/strava/"$1" };gcs'

alias dm="osascript -e 'tell app \"System Events\" to tell appearance preferences to set dark mode to not dark mode'"

# Target neovim for vim
alias vim=nvim
export EDITOR='nvim'

alias kcuc-pp='kubectl config set current-context prime-prod'
alias kcuc-ps='kubectl config set current-context prime-staging'
alias kcuc-mps='kubectl config set current-context map-platform-staging2'
alias kcuc-mpp='kubectl config set current-context map-platform-production2'

alias docker_kill_everything="sudo docker stop $(docker ps -a -q) && docker rm $(docker ps -a -q)"

# Jump into the devops cotainer
alias k8s="sudo cd && cd ~/Documents/platform-config/ && make run"

# Open a vim editor for the rc
alias profile="cd && vim .zshrc"

# Resource the profile
alias resource="source ~/.zshrc"

#show me sizes of things in my current directory
alias sizes='sudo du -sh */ | sort -rh'

alias switch_psql_14='brew unlink postgresql && brew link postgresql'
alias switch_psql_13='brew link --overwrite postgresql@13'

alias sqs-grep='$HOME/sqs-grep'

alias git-cleanup="git fetch --prune && git branch --format '%(refname:short) %(upstream:track)' | awk '$2 == \"[gone]\" { print $1 }' | xargs -r git branch -D"

alias check-unsets='echo "Dev:" && kustomize build ./deploy/clusters/dev/platform-development | grep unset; echo "Prod:" && kustomize build ./deploy/clusters/prod/platform-production | grep unset'

# Bat theme config.
export BAT_THEME="Catppuccin Mocha"

clear
echo -e "STATUS: \033[92mACTIVE\033[0m
Welcome :)

Some helpful tools:
  - cs [repo name]: cd to a Svenjr checkout repo locally
  - sizes: get the size of things in the current directory
  - resource: re-source this RC file
  - profile: vim edit this RC file
  - kcuc-pp(ps,mpp,mps): kubec context for prime-prod (prime-staging, map platform prod, map platform staging)
  - k8s: jump into the platform-config container
  - google [search]: google search straight from the terminal
  - hs [search]: search your history for past commands with containing this term
  - dm: toggle dark mode on the system
  - strava-login: use the aws script in config to login to AWS and docker"
export AWS_CONFIG_FILE=$HOME/.aws/config
alias fm-mfa-engineering='awsume fatmap-default-engineering -o fatmap-default && awsume -u'
alias fm-mfa-terraform='awsume fatmap-root-terraform --role-duration 3600'
[[ $commands[kubectl] ]] && source <(kubectl completion zsh)

eval "$(mise activate zsh)"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh


# Created by `pipx` on 2024-05-23 10:12:47
export PATH="$PATH:/Users/smccall/.local/bin"

unset ZSH_AUTOSUGGEST_USE_ASYNC
# The following lines have been added by Docker Desktop to enable Docker CLI completions.
fpath=(/Users/smccall/.docker/completions $fpath)
autoload -Uz compinit
compinit
# End of Docker CLI completions
export PATH="/opt/homebrew/opt/openjdk@11/bin:$PATH"

# Nix
if [ -e '/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh' ]; then
  . '/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh'
fi

# Set JAVA_HOME for this session
export JAVA_HOME=/opt/homebrew/opt/openjdk@11/libexec/openjdk.jdk/Contents/Home
export PATH="$JAVA_HOME/bin:$PATH"
