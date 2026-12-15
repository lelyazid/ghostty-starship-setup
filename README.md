# ghostty-starship-setup

My macOS terminal setup.

![The prompt: username and directory in a powerline bar, command duration and time on the right](docs/prompt.png)

## What's inside

- **[Ghostty](https://ghostty.org)**: the terminal, with the `datum (dark)` theme and slightly thicker text.
- **JetBrains Mono Nerd Font**: the font, with the icons the prompt uses.
- **[Starship](https://starship.rs)**: a two-line prompt based on [Catppuccin Powerline](https://starship.rs/presets/catppuccin-powerline). It shows the username, folder and git branch on the left, and command duration and time on the right.
- **zsh plugins**: completions, autosuggestions and syntax highlighting.

## Install

```sh
git clone https://github.com/lelyazid/ghostty-starship-setup.git && ghostty-starship-setup/install.sh
```

Then quit Ghostty with `Cmd+Q` and open it again.

The script installs the packages with Homebrew and symlinks the files in `config/` to the home folder. Existing configs are kept as `.bak`.

## License

[MIT](LICENSE)
