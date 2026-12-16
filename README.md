# Mark's dotfiles

One configuration for macOS, Omarchy/Arch workstations, and Ubuntu/Debian
servers. Zsh is the interactive shell and Herdr is the persistent terminal
workspace manager.

## Install

Clone the repository anywhere, then run:

```sh
./install
```

This installs the platform packages, links the tracked dotfiles into `$HOME`,
and configures Herdr to open Zsh in every new pane. It does **not** change
the account's login shell, unless requested.
Start either tool directly:

```sh
zsh
herdr
```

To make Zsh the account login shell too:

```sh
./install --set-shell
```

That opt-in adds the resolved `zsh` binary to `/etc/shells` and runs `chsh`.

## Supported systems

| System | Package path | Notes |
| --- | --- | --- |
| macOS (Intel/Apple silicon) | Homebrew | Installs `zsh`, `herdr`, `stow`, and the existing Brewfile tools. |
| Omarchy | `omarchy pkg add` | Uses Omarchy's package workflow when available, preserving its package/config migration behavior. |
| Arch Linux | `pacman` | Uses the same package list as Omarchy. |
| Ubuntu/Debian | `apt` | Installs Zsh from the distribution; Herdr uses its official architecture-aware installer. |

Ubuntu's path intentionally installs CLI tools only, which keeps it suitable
for headless servers. Herdr can be launched locally over SSH, or attached from
another device with `herdr --remote <ssh-host>`.

## How linking works

GNU Stow is the only linker. The repository is treated as one package and
`--dotfiles` converts names such as `dot-config` and `dot-gitconfig` into
`.config` and `.gitconfig` under `$HOME`.

The installer uses `--restow --no-folding`:

- `--restow` makes rerunning the installer idempotent.
- `--no-folding` links individual files instead of whole directories, so
  runtime files such as Herdr logs and Nushell-generated autoload files are not
  written into this Git repository.
- `--adopt` is deliberately not used. Unmanaged conflicts are moved to
  `~/.dotfiles-backup/<timestamp>` before linking instead of being copied into
  the repository.

Nushell follows the XDG path on Linux (`~/.config/nushell`) but defaults to
`~/Library/Application Support/nushell` on macOS. Stow creates the XDG links;
the installer adds the two macOS links explicitly and backs up conflicting
macOS files under `~/.dotfiles-backup/<timestamp>/nushell`.

The retired tmux file remains in the repository as a migration reference and
is ignored by Stow. Existing managed Powerlevel10k, and tmux symlinks are
removed when the installer runs; unrelated user-owned files are left alone.
The installer also unfolds directory links created by older versions of this
repository. Links owned by another configuration (including an Omarchy
default) are backed up before the tracked file-level links are created.

## Zsh configuration

`dot-zshrc` provides vi editing, shared history, completion, autosuggestions,
syntax highlighting, Oh My Posh (`mark.json`) and Git, Docker and Laravel shortcuts.
`p` opens `$PROJECTS` (`~/Code` on Linux or `~/Documents/Code` on macOS);
`p name` opens a direct path or uniquely named nested repository. `h` starts Herdr.
Use `~/.config/zsh/local.zsh` for untracked settings and `reload` to restart Zsh.
`dot-zlogin` prints the welcome banner for interactive login terminals only.
Omarchy helpers use the installed Bash functions. `cx` and `cy` start Claude and
Codex with their normal permission settings. `gd` refuses forced deletion.
Nushell config remains available for optional use; its history is separate.

## Herdr configuration

On Omarchy, **Super+Enter** opens or focuses Herdr in the default terminal
(Kitty on the MacBook). **Super+Ctrl+Enter** opens a separate plain terminal.
This uses Omarchy's launcher, not shell autostart, so SSH, scripts and explicit
terminal commands do not launch nested workspaces.

Herdr reads `~/.config/herdr/config.toml` on both Linux and macOS. The tracked
configuration selects Zsh, keeps the old `Ctrl+A` prefix, and carries over the
familiar pane controls. Ghostty's former `Ctrl+A` split bindings are removed so
those keystrokes reach Herdr:

| Keys | Action |
| --- | --- |
| `Ctrl+A`, then `h/j/k/l` | Move between panes |
| `Ctrl+A`, then `v` | Split vertically |
| `Ctrl+A`, then `-` | Split horizontally |
| `Ctrl+A`, then `+` | Zoom/unzoom a pane |
| `Ctrl+A`, then `1`…`9` | Select a tab |

Run `herdr server reload-config` after editing the Herdr config. Edit `~/.zshrc` to change the shell configuration.
