# ==============================================================================
# ENVIRONMENT & PATHS
# ==============================================================================
export ZSH="$HOME/.oh-my-zsh"
export ZSH_THEME="robbyrussell"

fpath+=~/.zsh/zsh-completions/src

# ==============================================================================
# PLUGINS & OH-MY-ZSH
# ==============================================================================
plugins=(
    git
)

source $ZSH/oh-my-zsh.sh

# Manual Plugin Sourcing
source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# ==============================================================================
# ALIASES
# ==============================================================================

# -- Config Management --
alias nvimconf="cd ~/.config/nvim"
alias zshconf="nvim ~/.zshrc"
alias ohmyzsh="nvim ~/.oh-my-zsh"
alias tmuxconf="nvim ~/.tmux.conf"

# -- Git --
alias gaa="git add -A"
alias gc="git commit"
alias gdiff="git diff HEAD^ HEAD"
alias gpl="git pull"
alias gp="git push"
alias gst="git status"
alias gr="git reset"

# ==============================================================================
# FUNCTIONS
# ==============================================================================

# -- C++ / Competitive Programming --
coFast() {
    g++ -std=c++23 -O0 $1.cpp -o $1 -Wall -Wshadow -Wconversion \
    -Wno-sign-conversion -Wno-sign-compare -Wfloat-equal -fsanitize=undefined;
}

run() {
    coFast $1 && ./$1;
}

inf() {
    number="${2:-0}";
    coFast $1 && ./$1 < "$1_input$number.txt";
    echo "----\n";
}

# ==============================================================================
# EXTERNAL TOOLS (NVM, GCloud, etc)
# ==============================================================================

# -- Google Cloud SDK --
if [ -f '/Users/jhli/google-cloud-sdk/path.zsh.inc' ]; then
    . '/Users/jhli/google-cloud-sdk/path.zsh.inc'
fi

if [ -f '/Users/jhli/google-cloud-sdk/completion.zsh.inc' ]; then
    . '/Users/jhli/google-cloud-sdk/completion.zsh.inc'
fi

# -- NVM (Node Version Manager) --
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# -- Local Env --
[ -f "$HOME/.local/bin/env" ] && . "$HOME/.local/bin/env"


PATH="$PATH:$HOME/go/bin"
