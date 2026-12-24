Shell, git, prompt and Neovim config for macOS and Linux. Minimal on purpose.

```bash
git clone https://github.com/teeeg/dotfiles.git ~/dotfiles
```

```bash
~/dotfiles/install.sh
```

`install.sh` symlinks the configs into `$HOME` (anything already there is moved
to `*.bak.<timestamp>`) and, if [Homebrew](https://brew.sh) is installed, runs
the `Brewfile`. Without Homebrew it only links: every tool is optional and the
shell starts cleanly without it. Rerun it any time; update with `git pull`.

On Linux, install zsh with the system package manager and make it your shell:

```bash
chsh -s "$(command -v zsh)"
```

Restart your terminal, then set your email for this machine:

```bash
git config -f ~/.gitconfig.local user.email you@example.com
```

## What's here

| File | Purpose |
| --- | --- |
| `.zshrc`, `.zenv`, `.zaliases` | zsh: history, PATH, completions, colored `ls`/`grep` |
| `starship.toml` | Two-line prompt: directory, git, then `>`. Shows the hostname over SSH. No special font needed. |
| `nvim/init.lua` | Neovim with built-ins only, no plugins |
| `.gitconfig`, `.gitignore_global` | Git defaults |
| `Brewfile` | Tools; Docker/Colima and the font are macOS-only |

## Per-machine settings

Untracked files, loaded if present: `~/.zenv.local`, `~/.zaliases.local`,
`~/.gitconfig.local`.

Commit signing lives in `~/.gitconfig.local`. `install.sh` turns it on when
`~/.ssh/id_ed25519.pub` exists; machines without a key commit unsigned.
