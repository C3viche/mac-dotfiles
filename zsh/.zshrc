# >>> juliaup initialize >>>

# !! Contents within this block are managed by juliaup !!

path=("${HOME}/.juliaup/bin" $path)
export PATH
# Tab completion for juliaup and julia channel selection
[ -f "${HOME}/.julia/juliaup/completions/zsh.zsh" ] && source "${HOME}/.julia/juliaup/completions/zsh.zsh"

# <<< juliaup initialize <<<

eval "$(starship init zsh)"

# Commands to start at init
neofetch

# Aliases
alias nosleep=caffeinate -t 360000
alias lsalias="grep -in --color -e '^alias\s+*' ~/.dotfiles/zsh/.zshrc | sed 's/alias //' | grep --color -e ':[a-z][a-z0-9]*'"
rmount() {
    mkdir -p "$2"
    nohup sshfs "$1:" "$2" \
        -o reconnect \
        -o ServerAliveInterval=15 \
        -o ServerAliveCountMax=3 \
        > /tmp/sshfs-"$1".log 2>&1 < /dev/null &
    disown
}

# Exports to PATH
# export PATH=$PATH:/Users/crisemble/.spicetify
export PATH="/opt/homebrew/Cellar/ruby/3.3.0/bin:$PATH"
export PATH="$PATH:/Users/crisemble/.local/bin" # Created by `pipx` on 2024-03-15 23:01:45
export PATH="/opt/homebrew/opt/sqlite/bin:$PATH"
export PATH=$PATH:/Applications/SWI-Prolog.app/Contents/MacOS
export PATH=$PATH:/opt/homebrew/share/google-cloud-sdk/bin

# Git Autocompletion
zstyle ':completion:*:*:git:*' script ~/.dotfiles/scripts/.git-completion.bash
fpath=(~/.dotfiles/scripts/.zsh $fpath)
autoload -Uz compinit && compinit

export PATH="/opt/homebrew/anaconda3/bin:$PATH"

# Securely retrieve GitHub PAT for Gemini CLI
export GITHUB_PERSONAL_ACCESS_TOKEN=$(security find-generic-password -a "$USER" -s "GEMINI_GITHUB_PAT" -w)

# Custom binaries
export PATH="$HOME/.bin:$PATH"

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/opt/homebrew/Caskroom/miniconda/base/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/opt/homebrew/Caskroom/miniconda/base/etc/profile.d/conda.sh" ]; then
        . "/opt/homebrew/Caskroom/miniconda/base/etc/profile.d/conda.sh"
    else
        export PATH="/opt/homebrew/Caskroom/miniconda/base/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<

# Java versions
unalias java11 2>/dev/null
unalias java25 2>/dev/null

java11() {
    export JAVA_HOME=$(/usr/libexec/java_home -v 11)
    echo "Switched to Java 11"
    java -version
}

java25() {
    export JAVA_HOME=$(/usr/libexec/java_home -v 25)
    echo "Switched to Java 25"
    java -version
}
export PATH="$PATH:$(go env GOPATH)/bin"

# Added by Antigravity
export PATH="/Users/crisemble/.antigravity/antigravity/bin:$PATH"

# bun completions
[ -s "/Users/crisemble/.bun/_bun" ] && source "/Users/crisemble/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
export PATH="/opt/homebrew/opt/binutils/bin:$PATH"
