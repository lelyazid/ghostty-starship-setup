#!/usr/bin/env bash
# Installs the terminal setup: Ghostty, the font, Starship and zsh plugins,
# then symlinks the configs in ./config into place.
set -euo pipefail
cd "$(dirname "$0")"

echo "🍺 Installing Homebrew (if missing)..."
if ! command -v brew >/dev/null; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  eval "$(/opt/homebrew/bin/brew shellenv 2>/dev/null || /usr/local/bin/brew shellenv)"
fi

echo; echo "📦 Installing packages from Brewfile..."
# Fails for apps/fonts already installed by hand; that's fine, they're there.
brew bundle || echo "   ⚠️  Some packages were skipped (probably already installed)"

echo; echo "🔗 Linking configs (existing files are kept as .bak)..."
link() {
  mkdir -p "$(dirname "$2")"
  [[ -e "$2" && ! -L "$2" ]] && mv "$2" "$2.bak"
  ln -sfn "$PWD/$1" "$2"
  echo "   ✅ ${2/#$HOME/~} → $1"
}
link config/zshrc                  ~/.zshrc
link config/starship.toml          ~/.config/starship.toml
link config/ghostty/config.ghostty ~/.config/ghostty/config.ghostty

echo; echo "🎉 Done! Reload Ghostty (Cmd+Shift+,) and run: exec zsh"
