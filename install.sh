#!/bin/bash
# Links configs into $HOME and installs packages via Homebrew when available.
# Safe to rerun. Works on macOS and Linux.
set -euo pipefail

DOTFILES="$(cd "$(dirname "$0")" && pwd)"

# Symlink $1 (in repo) to $2, moving aside anything that isn't already a symlink
link() {
  local src="$DOTFILES/$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [[ -e "$dst" && ! -L "$dst" ]]; then
    mv "$dst" "$dst.bak.$(date +%Y%m%d%H%M%S)"
    echo "  backed up existing $dst"
  fi
  ln -sfn "$src" "$dst"
}

echo "Creating symlinks..."
link .zshrc            "$HOME/.zshrc"
link .zenv             "$HOME/.zenv"
link .zaliases         "$HOME/.zaliases"
link .gitconfig        "$HOME/.gitconfig"
link .gitignore_global "$HOME/.gitignore_global"
link starship.toml     "$HOME/.config/starship.toml"
link nvim              "$HOME/.config/nvim"

# Find Homebrew (Apple Silicon, Intel Mac, Linux)
if ! command -v brew &>/dev/null; then
  for b in /opt/homebrew/bin/brew /usr/local/bin/brew /home/linuxbrew/.linuxbrew/bin/brew; do
    if [[ -x $b ]]; then
      eval "$($b shellenv)"
      break
    fi
  done
fi

if command -v brew &>/dev/null && [[ ! -w "$(brew --prefix)" ]]; then
  echo "Homebrew belongs to another user: skipping packages."
  echo "  As that user, run: brew bundle --file=$DOTFILES/Brewfile"
elif command -v brew &>/dev/null; then
  echo "Installing packages..."
  brew bundle --file="$DOTFILES/Brewfile" ||
    echo "Warning: some packages failed to install (see above). Continuing."
else
  echo "Homebrew not found: skipping packages."
  echo "  Install it from https://brew.sh and rerun, or install the tools in"
  echo "  the Brewfile yourself. The configs work without them."
fi

# Rust completions (read from ~/.zsh/completions by .zshrc)
if command -v rustup &>/dev/null; then
  mkdir -p "$HOME/.zsh/completions"
  rustup completions zsh       > "$HOME/.zsh/completions/_rustup"
  rustup completions zsh cargo > "$HOME/.zsh/completions/_cargo"
fi

# Sign commits on machines that have an SSH key; others commit unsigned
LOCAL="$HOME/.gitconfig.local"
if [[ -f "$HOME/.ssh/id_ed25519.pub" ]] && ! git config -f "$LOCAL" commit.gpgsign &>/dev/null; then
  git config -f "$LOCAL" gpg.format ssh
  git config -f "$LOCAL" user.signingkey "$HOME/.ssh/id_ed25519.pub"
  git config -f "$LOCAL" gpg.ssh.allowedSignersFile "$HOME/.ssh/allowed_signers"
  git config -f "$LOCAL" commit.gpgsign true
  echo "Enabled SSH commit signing in $LOCAL"
fi

command -v zsh &>/dev/null || echo "Note: zsh is not installed; install it with your package manager."

echo ""
echo "Done! Restart your terminal."
