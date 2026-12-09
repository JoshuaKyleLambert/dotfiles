# --- History & Core Options ---
HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY HIST_IGNORE_DUPS HIST_IGNORE_SPACE

# --- PATH Setup ---
export PATH="$HOME/.local/bin:$PATH"

# --- Environment Detection (WSL vs Dev Container) ---
if [[ -n "$REMOTE_CONTAINERS" || -n "$CODESPACES" ]]; then
    export IS_CONTAINER=1
elif grep -qi microsoft /proc/version 2>/dev/null; then
    export IS_WSL=1
    # Open URLs/files in Windows default browser from WSL
    alias open="explorer.exe"
fi

# --- Modern CLI Aliases (Safe Fallbacks) ---
if command -v eza &> /dev/null; then
    alias ls="eza --icons --group-directories-first"
    alias ll="eza -la --icons --git --group-directories-first"
    alias tree="eza --tree --icons"
else
    alias ll="ls -la"
fi

command -v bat &> /dev/null && alias cat="bat --paging=never"
command -v lazygit &> /dev/null && alias lg="lazygit"

# --- Tool Initializations ---
command -v starship &> /dev/null && eval "$(starship init zsh)"
command -v zoxide &> /dev/null && eval "$(zoxide init zsh)"

if command -v fzf &> /dev/null; then
    # Enables Ctrl+R history search and Ctrl+T file search
    source <(fzf --zsh) 2>/dev/null || true
fi

# --- Local Secrets / Machine-Specific Overrides ---
[[ -f "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"
