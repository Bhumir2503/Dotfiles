# ==========================================
# .zshrc
# ==========================================

export LANG=en_US.UTF-8
export TERM=xterm-256color

# Homebrew
if [[ -d /opt/homebrew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# User-installed tools (uv, claude)
export PATH="$HOME/.local/bin:$PATH"

# Starship prompt (Catppuccin Latte Powerline)
eval "$(starship init zsh)"

# Zoxide (smart cd)
eval "$(zoxide init zsh)"

# fzf key bindings (Ctrl-R history, Ctrl-T files) and completion
source <(fzf --zsh)

# Zsh plugins (syntax highlighting must be loaded last)
source "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
source "$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
