# ghostty-starship-setup

My macOS terminal setup, reproducible with one command:

- **[Ghostty](https://ghostty.org)**: the terminal, with the `datum (dark)` theme, `linear-corrected` alpha blending (so text weight looks the same whatever its colour) and slightly thickened text.
- **JetBrains Mono Nerd Font**: the font (`JetBrainsMonoNL Nerd Font Mono`), including the powerline glyphs the prompt needs.
- **[Starship](https://starship.rs)**: the prompt, based on the [Catppuccin Powerline](https://starship.rs/presets/catppuccin-powerline) preset.
- **zsh plugins**: `zsh-completions`, `zsh-autosuggestions` and `zsh-syntax-highlighting` (with bold and path underlines turned off, so words don't change weight or style while typing).

The prompt looks like this:

![The prompt: username and directory in a powerline bar, command duration and time on the right](docs/prompt.png)

The bar is username → directory, plus a teal git segment (branch and changes) that only appears inside a repo. All arrows join seamlessly. The time sits on the right, and you type on the line below.

## Install

```sh
git clone https://github.com/lelyazid/ghostty-starship-setup.git && ghostty-starship-setup/install.sh
```

Then open Ghostty (or reload its config with `Cmd+Shift+,`) and run `exec zsh`.

The script does three things:

1. **Installs Homebrew** if it's missing.
2. **Installs the packages** in the [`Brewfile`](Brewfile). Apps or fonts you already installed by hand are skipped.
3. **Symlinks the configs** from `config/` into place, so editing a file here changes your live setup. An existing file is kept as `<file>.bak`.

It's safe to run again.

## What goes where

| Repo file | Installed to | What it is |
|---|---|---|
| `config/zshrc` | `~/.zshrc` | Loads Homebrew, completions, Starship and both plugins |
| `config/starship.toml` | `~/.config/starship.toml` | The prompt layout and Catppuccin colours |
| `config/ghostty/config.ghostty` | `~/.config/ghostty/config.ghostty` | Theme, font, thickening, padding and alpha blending |

## License

[MIT](LICENSE): free to use, copy and modify.
