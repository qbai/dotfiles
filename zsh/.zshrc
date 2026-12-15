# Path to your oh-my-zsh installation.
export ZSH=~/.oh-my-zsh

# Set name of the theme to load.
# Look in ~/.oh-my-zsh/themes/
# Optionally, if you set this to "random", it'll load a random theme each
# time that oh-my-zsh is loaded.

# bira gnzh muse agnoster gentoo kolo miloshadzic
 ZSH_THEME="bira"

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion. Case
# sensitive completion must be off. _ and - will be interchangeable.
 HYPHEN_INSENSITIVE="true"

# Uncomment the following line to disable bi-weekly auto-update checks.
 DISABLE_AUTO_UPDATE="true"

# Uncomment the following line to change how often to auto-update (in days).
 export UPDATE_ZSH_DAYS=30

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
 COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# The optional three formats: "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
 HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load? (plugins can be found in ~/.oh-my-zsh/plugins/*)
# Custom plugins may be added to ~/.oh-my-zsh/custom/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
#plugins=(git tmux autojump osx sudo cp)
plugins=(git autojump sudo cp pip last-working-dir thefuck cd-ls)


# User configuration
source ~/.bashrc

#alias -s gz='tar -xzvf'
#alias -s tgz='tar -xzvf'
#alias -s bz2='tar -xjvf'
alias -s {gz,tgz,bz2}='tar -xzvf'
alias -s zip='unzip'
alias -s xz='xz -d'

#alias -s txt='less'
#alias -s txt='sudo bat'
#alias -s log='less'
#alias -s log='sudo bat'
#alias -s rtf='less'
#alias -s rtf='sudo bat'
#alias -s conf='less'
#alias -s conf='sudo bat'
#alias -s properties='less'
#alias -s properties='sudo bat'
#alias -s csv='less'
#alias -s csv='sudo bat'
#alias -s yml='sudo bat'
#alias -s {txt,log,rtf,conf,properties,csv,yml,json}='moar'
alias -s {txt,log,rtf,conf,properties,csv,yml,xml}="sudo -E bat -p --pager='less -I'"

alias -s {json}='fx'

#alias -s md='glow -p'
#alias -s rst='glow -p'
alias -s {md,rst}='glow -p'

#alias -s c='emacsclient -t'
#alias -s cpp='emacsclient -t'
#alias -s cxx='emacsclient -t'
#alias -s h='emacsclient -t'
#alias -s hpp='emacsclient -t'
#alias -s hxx='emacsclient -t'
#alias -s py='emacsclient -t'
#alias -s s='emacsclient -t'
#alias -s asm='emacsclient -t'
#alias -s el='emacsclient -t'
alias -s {c,cpp,cxx,h,hpp,hxx,py,s,asm,el}='emacsclient -t'

#alias -s png='eog'
#alias -s jpg='eog'

alias -s pdf='evince'

#alias -s mkv='mpv'
#alias -s mp4='mpv'
alias -s {mkv,mp4}='mpv'

alias -s torrent='aria2c'



if [ "$(uname -n)" = "sublime" ]; then 	# macos
	alias -s {png,jpg,JPG,jpeg,webp}='mcat'
else									# oh-my-linux
	alias -s {png,jpg,JPG,jpeg,webp}='eog'
fi



# linux for autojump
#[[ -s ~/.autojump/etc/profile.d/autojump.sh ]] && . ~/.autojump/etc/profile.d/autojump.sh
[[ -s /usr/local/etc/profile.d/autojump.sh ]] && source /usr/local/etc/profile.d/autojump.sh
autoload -U compinit && compinit -u

#export PATH="/usr/local/sbin:/usr/local/bin:.:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:/opt/X11/bin:$PATH"
# export MANPATH="/usr/local/man:$MANPATH"

source $ZSH/oh-my-zsh.sh

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# ssh
# export SSH_KEY_PATH="~/.ssh/dsa_id"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

# click 2 esc to do sudo command ,that's cool
sudo-command-line() {
     [[ -z $BUFFER ]] && zle up-history
     [[ $BUFFER != sudo\ * ]] && BUFFER="sudo $BUFFER"
     zle end-of-line
}
zle -N sudo-command-line
bindkey "\e\e" sudo-command-line

alias l='ls -ltrah'
alias grep='grep -i -E --color=always --exclude-dir={.bzr,CVS,.git,.hg,.svn}'
alias ls='ls --color=always -a'
alias fd='fd --glob'
export CD_LS_COMMAND="ls -l -t -r -a -h"

unalias pip 2>/dev/null

# first create pip venv
#	cd ~ && python3 -m venv .venv

# second config uv
alias pip='uv pip'
alias pip3='uv pip'

source ~/dotfiles/thyme/sh/f.sh
