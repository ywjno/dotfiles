# dotfiles

This repository contains my development environment configuration files. It currently manages settings for `git`, `mise`, `sheldon` (Zsh plugin manager), and `lazygit`.

## Prerequisites

- [mise](https://mise.jdx.dev/getting-started.html) (recommended, to install the managed tools)
- `curl` or `wget` on Linux / macOS / WSL, or PowerShell on Windows, for the setup scripts

Recommended environments: Linux / macOS / Windows (the repository follows the `$HOME/.config` layout).

## Repository Structure

```text
.
|-- .gitconfig
|-- .config
|   |-- lazygit/config.yml
|   |-- mise/config.toml
|   `-- sheldon/plugins.toml
`-- scripts
    |-- install.ps1
    `-- install.sh
```

- `.gitconfig`: Git aliases, diff/merge behavior, and `delta` settings
- `.config/mise/config.toml`: tool versions and tasks (including `config:zsh`)
- `.config/sheldon/plugins.toml`: Zsh plugin definitions
- `.config/lazygit/config.yml`: Lazygit settings (uses `difft` as external diff)

## Setup

The scripts download each file directly from GitHub raw URLs. They back up existing files next to the originals using a fixed `.prefile` suffix plus timestamp rotation (for example, `config.toml.prefile`).

### Linux / macOS (or WSL)

```sh
# with curl
bash -c "$(curl -fsSL https://raw.githubusercontent.com/ywjno/dotfiles/master/scripts/install.sh)"

# or with wget
bash -c "$(wget -qO- https://raw.githubusercontent.com/ywjno/dotfiles/master/scripts/install.sh)"
```

### Windows (PowerShell)

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "iwr -UseBasicParsing https://raw.githubusercontent.com/ywjno/dotfiles/master/scripts/install.ps1 | iex"
```

### Install tools and configure Zsh (optional but recommended)

```sh
mise install
```

If your login shell is `zsh`, add the sheldon initialization to `~/.zshrc` using the mise task (`sheldon` is installed by `mise install`):

```sh
mise run config:zsh
```

Or add `eval "$(sheldon source)"` to `~/.zshrc` manually.

## Common Maintenance Commands

```sh
git config --file .gitconfig --list >/dev/null   # Validate .gitconfig
bash -n scripts/install.sh                      # Validate Bash script syntax
mise tasks ls                                    # Validate mise config parsing
git diff HEAD --check                            # Check whitespace/conflict markers (staged and unstaged)
```

## Notes

- `lazygit` uses `difftastic` (`difft`) as its external diff command, which is installed via `mise install`.
- Do not commit tokens, private paths, or machine-specific usernames.
