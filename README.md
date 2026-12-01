# dotfiles

Personal dotfiles, managed with [chezmoi](https://www.chezmoi.io).

## Managed

- `~/.zshrc` — interactive shell: oh-my-zsh, powerlevel10k theme, plugins, aliases
- `~/.zprofile` — login-shell environment: PATH, Homebrew, asdf, Erlang/kerl build flags, editor
- `~/.p10k.zsh` — powerlevel10k prompt config (nerdfont-v3 icons)
- `~/.oh-my-zsh` — external, cloned from [ohmyzsh/ohmyzsh](https://github.com/ohmyzsh/ohmyzsh)
- `~/.oh-my-zsh/custom/themes/powerlevel10k` — external, cloned from [romkatv/powerlevel10k](https://github.com/romkatv/powerlevel10k)
- `~/.oh-my-zsh/custom/plugins/zsh-autosuggestions`, `zsh-syntax-highlighting` — external, cloned from [zsh-users](https://github.com/zsh-users)
- `~/.config/nvim` — external, cloned from [guisaez/nvim-config](https://github.com/guisaez/nvim-config)
- `~/.config/ghostty/config.ghostty` — tracked directly in this repo
- `~/.config/ghostty/cursor_warp.glsl` — cursor shader copied from [sahaj-b/ghostty-cursor-shaders](https://github.com/sahaj-b/ghostty-cursor-shaders) (MIT, notice in the file), with `DURATION` lowered to 0.1
- `~/.config/tmux` — tracked directly in this repo (see [its README](private_dot_config/tmux/README.md)); `~/.tmux.conf` is a loader for tmux < 3.2
- `~/.config/tmux/plugins/tpm` — external, cloned from [tmux-plugins/tpm](https://github.com/tmux-plugins/tpm)
- `~/.claude/statusline.sh`, `~/.claude-personal/statusline.sh` — Claude Code status line (model │ directory (branch) │ context left │ output style); both render from `.chezmoitemplates/claude-statusline.sh`
- `~/.claude/settings.json`, `~/.claude-personal/settings.json` — only the `statusLine` key is managed (a `modify_` template); Claude Code owns the rest of the file

## Packages

`Brewfile` lists only what the shell config needs (git, chezmoi, neovim, asdf, make, fzf, and FiraCode Nerd Font for powerlevel10k and Ghostty). It isn't deployed to `~` (see `.chezmoiignore`).

`run_onchange_before_install-packages.sh.tmpl` installs them before chezmoi writes any dotfiles:

- **macOS:** installs Homebrew if missing, then `brew bundle --no-upgrade` with the `Brewfile`. Re-runs whenever the `Brewfile` changes.
- **Debian/Ubuntu:** `apt-get install` of zsh, git, curl, make, fzf and neovim (no font; it comes from the local terminal).

## Usage

```sh
sh -c "$(curl -fsLS get.chezmoi.io)" -- -b "$HOME/.local/bin" init --apply guisaez/dotfiles
```

This installs chezmoi to `~/.local/bin`, clones this repo, installs packages, then applies the dotfiles.

Not automated:

- macOS: the Homebrew installer may prompt to install the Xcode Command Line Tools.
- Linux: make zsh the login shell with `chsh -s "$(command -v zsh)"`.
- asdf isn't installed on Linux; install it separately if needed.
