# tmux

tmux configuration with vim-style keys, session save/restore, and popup
utilities. Adapted from
[radleylewis/dotfiles](https://github.com/radleylewis/dotfiles/tree/master/.config/tmux),
kept compatible with tmux 3.0a (Ubuntu 20.04).

## Files

| Path | Purpose |
|------|---------|
| `~/.config/tmux/tmux.conf` | The configuration |
| `~/.tmux.conf` | Loader: tmux < 3.2 only reads this path, so it sources the file above. Does nothing on 3.2+ |
| `~/.config/tmux/scripts/` | Popup scripts (session menu, SSH picker) |
| `~/.config/tmux/plugins/tpm` | [TPM](https://github.com/tmux-plugins/tpm), cloned by chezmoi (`.chezmoiexternal.toml`) |
| `~/.config/tmux/plugins/*` | Plugins installed by TPM (not tracked) |

## Requirements

- tmux 3.0 or later. Popups need 3.2/3.3 and are skipped on older versions (see [Compatibility](#compatibility))
- `git` (TPM installs plugins with it)
- `fzf` for the session menu and SSH picker
- `lazygit` for the lazygit popup
- A [Nerd Font](https://www.nerdfonts.com/) for the icons in the status bar, status messages and popup title
- A UTF-8 locale (e.g. `LANG=en_US.UTF-8`); without one, tmux shows the icons as `_`
- A terminal with true colour (the theme uses hex colours)

## Theme

Melange colours, taken from upstream. The status bar sits at the top:

- Left: session name on a yellow block
- Middle: windows as `󰈚 index:name`, the current one highlighted
- Right: time, date, `user@host`

Change the colours in the `##### Theme (melange) #####` block of `tmux.conf`;
the palette is listed in its comments.

## Install

```sh
chezmoi apply ~/.tmux.conf ~/.config/tmux
```

Then start tmux and press `prefix + I` (capital i) to install the plugins.

Reloading (`prefix + r`) adds and changes bindings but never removes old ones.
After removing or renaming a binding, restart the server with `tmux kill-server`
(this ends all sessions).

## Keybindings

**Prefix:** `Ctrl + a`. Press it twice to send a literal `Ctrl + a`.

### Panes

| Shortcut | Action |
|----------|--------|
| `prefix + \|` | Split side by side |
| `prefix + -` | Split top / bottom |
| `prefix + h/j/k/l` | Move to pane left / down / up / right |
| `Ctrl + h/j/k/l` | Same, without prefix ([vim-tmux-navigator](https://github.com/christoomey/vim-tmux-navigator)). Not from inside Neovim: the Neovim side of the plugin isn't installed |
| `Ctrl + \` | Previous pane (vim-tmux-navigator) |
| `prefix + H/J/K/L` | Resize by 5 cells (repeatable: keep pressing without the prefix) |
| `prefix + m` | Zoom / unzoom pane |
| `prefix + b` | Break pane into its own window |
| `prefix + x` | Kill pane (no confirmation) |
| `prefix + u` | Kill pane (asks first) |

tmux's own pane keys still work: `prefix + arrows`, `prefix + o` (next),
`prefix + ;` (last), `prefix + q` (show numbers), and mouse clicks.

### Windows and sessions

| Shortcut | Action |
|----------|--------|
| `prefix + c` | New window in the current directory |

Windows and panes are numbered from 1, and windows renumber when one closes.
Closing the last window of a session switches to another session instead of
detaching.

### Copy mode (vi keys)

| Shortcut | Action |
|----------|--------|
| `prefix + [` | Enter copy mode |
| `v` | Begin selection |
| `y` | Copy selection and exit |

`y` copies into tmux's buffer and, through `set-clipboard on`, into the
terminal's clipboard (OSC 52). In Ghostty this needs `clipboard-write = allow`.
This also works over SSH. It replaces tmux-yank's `y`, which needs
`pbcopy`/`xclip`/`xsel` and shows an error on machines without them.

### Popups

| Shortcut | Action | tmux |
|----------|--------|------|
| `prefix + w` | Session / window switcher (fzf) | 3.3+ |
| `prefix + T` | Scratchpad: throwaway shell in the current directory | 3.2+ |
| `prefix + g` | lazygit in the current pane's directory | 3.3+ |
| `prefix + S` | SSH to a host from `~/.ssh/config`, in a new window | 3.3+ |

### General

| Shortcut | Action |
|----------|--------|
| `prefix + r` | Reload config |
| `prefix + I` | Install plugins (TPM) |
| `prefix + U` | Update plugins (TPM) |
| `prefix + Alt-u` | Remove plugins no longer in the config (TPM) |
| `prefix + Ctrl-s` / `prefix + Ctrl-r` | Save / restore sessions (tmux-resurrect) |

## Popups in detail

### Session switcher: `scripts/tmux-menu.sh`

Lists every session (skipping any named `_popup_*`) with its windows in fzf,
as a tree. Selecting a session switches to it; selecting a window switches
to that window. `Esc` cancels.

- Session names containing spaces don't work (the script takes the first word).

### Scratchpad

Opens your shell in a popup, in the current pane's directory. No script and
no session: `exit` or `Ctrl-d` closes it and nothing is kept. Every key,
including `Ctrl-a`, goes to the shell.

- Each `prefix + T` starts a fresh shell; closing it ends anything running
  in it.
- No copy mode or mouse scrollback inside the popup.

### lazygit

Runs `lazygit` in the current pane's directory. Quitting lazygit closes the
popup. No script.

### SSH picker: `scripts/tmux-ssh.sh`

Reads `Host` lines from `~/.ssh/config` (first alias of each line, wildcard
entries skipped), lets you pick one in fzf, and opens a new window named after
the host running `ssh <host>`. The window closes when the SSH session ends.

- Hosts defined in files pulled in with `Include`, and second aliases on a
  `Host` line, are not listed.

## Plugins

Managed by TPM; installed with `prefix + I`.

| Plugin | Purpose |
|--------|---------|
| [vim-tmux-navigator](https://github.com/christoomey/vim-tmux-navigator) | `Ctrl + h/j/k/l` pane navigation |
| [tmux-resurrect](https://github.com/tmux-plugins/tmux-resurrect) | Save / restore sessions, including pane contents |
| [tmux-continuum](https://github.com/tmux-plugins/tmux-continuum) | Saves automatically every minute; restores when the tmux server starts |
| [tmux-yank](https://github.com/tmux-plugins/tmux-yank) | Clipboard helpers (its `y` in copy mode is overridden, see above) |

## Compatibility

Tested on tmux 3.8 (macOS) and 3.0a (Ubuntu 20.04).

| Feature | Needs | On older versions |
|---------|-------|-------------------|
| Config at `~/.config/tmux/tmux.conf` | 3.2 | Loaded through `~/.tmux.conf` |
| Scratchpad popup | 3.2 | Skipped |
| Session, lazygit and SSH popups (`-b`, `-T` flags) | 3.3 | Skipped; `prefix + w` keeps tmux's default tree |
| Extended keys (Shift/Ctrl + Enter etc. reach programs) | 3.2 | Skipped |

Version checks use `%if #{>=:#{version},X}` blocks, so tmux never sees
commands it doesn't know. An unknown command would make tmux reject the whole
file.
