# dotfiles

Personal dotfiles, managed with [chezmoi](https://www.chezmoi.io).

## Managed

- `~/.config/nvim` — external, cloned from [guisaez/nvim-config](https://github.com/guisaez/nvim-config)
- `~/.config/ghostty/config.ghostty` — tracked directly in this repo
- `~/.config/ghostty/shaders` — external, cloned from [sahaj-b/ghostty-cursor-shaders](https://github.com/sahaj-b/ghostty-cursor-shaders)
- `~/.config/tmux` — tracked directly in this repo (see [its README](private_dot_config/tmux/README.md)); `~/.tmux.conf` is a loader for tmux < 3.2
- `~/.config/tmux/plugins/tpm` — external, cloned from [tmux-plugins/tpm](https://github.com/tmux-plugins/tpm)
- `~/.claude/statusline.sh`, `~/.claude-personal/statusline.sh` — Claude Code status line (model │ directory (branch) │ context left │ output style); both render from `.chezmoitemplates/claude-statusline.sh`
- `~/.claude/settings.json`, `~/.claude-personal/settings.json` — only the `statusLine` key is managed (a `modify_` template); Claude Code owns the rest of the file

## Usage

```sh
chezmoi init --apply guisaez/dotfiles
```
