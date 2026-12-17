# --------------------------------
# .bashrc -- Raeid-U
# --------------------------------

export BASH_SILENCE_DEPRECATION_WARNING=1

~/dotfiles/scripts/ascii_welcome.sh

# Aliases for navigation
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias ..='cd ..'
alias ...='cd ../..'
alias cl="clear && source ~/.bashrc"
alias gitignore="git rm -r --cached ."
alias study="~/dotfiles/scripts/study_timer.sh"
alias getip="ipconfig getifaddr en0"


# Function to fetch the current Git branch
get_git_branch() {
    git rev-parse --abbrev-ref HEAD 2>/dev/null
}

# Custom shell prompt with Git branch
export PS1="۩ \[\033[01;34m\]Raeid-U: \[\033[01;32m\]\W \[\033[01;33m\]\$(get_git_branch)\[\033[00m\] $ "

# Environment variables (add any interactive-specific environment variables here)
export EDITOR="code"
export VISUAL="code"

# dev
# ---
# Rust development
. "$HOME/.cargo/env"

# Postgres development
export PATH="/opt/homebrew/opt/postgresql@15/bin:$PATH"

# Add Sublime Text to PATH
export PATH="/Applications/Sublime Text.app/Contents/SharedSupport/bin:$PATH"

# Add mactex to PATH
export PATH=/Library/TeX/texbin:$PATH
export PATH="$HOME/.cargo/bin:$PATH"
