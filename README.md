# Dotfiles

Personal configuration files and setup scripts for my development environment. All configs are managed as symlinks so updates are instantly reflected in `$HOME`.

## Contents

- **Shell** – `.zshrc` (Oh My Zsh) with autosuggestions and syntax highlighting plugins.
- **Vim** – `init.vim` driven by vim-plug: git integration, formatting and more. coc.nvim is installed optionally but disabled by default; enable it with `VIM_COC=1 vim` or the `vimc` alias. `gh` shows detailed information for the symbol under the cursor (coc hover when available, otherwise ctags definition info).
- **Tmux** – `.tmux.conf` with omarchy-style keybindings.
- **Kitty** – terminal config with a themed color scheme (`kitty/`).
- **Foot** – terminal config pinned to Gruvbox dark regardless of the system theme (`foot/`).
- **Editor / tooling defaults** – `.clang-format`, `.clang-tidy`, `.editorconfig`, `.gitconfig`, `.gitignore_global`.

## Requirements

- `git`
- `fzf` (for the Oh My Zsh fzf plugin)
- `vim` and `curl` (for vim-plug)
- `node` (optional, for coc.nvim)
- `fzf`, `rg` and [Universal Ctags](https://github.com/universal-ctags/ctags) (optional, for `<leader>g`/`<leader>G` symbol search: always shown in an fzf window, using coc data when available or ctags as fallback)
- [Oh My Zsh](https://ohmyz.sh/) for `.zshrc`
- [Kitty](https://sw.kovidgoyal.net/kitty/) terminal
- [Foot](https://codeberg.org/dnkl/foot) terminal

## Installation

Clone the repository:

```bash
git clone https://github.com/mattxlee/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
```

Configs are split into separate install scripts, each idempotent (existing files are left untouched):

| Script | What it links |
| --- | --- |
| `install-env.sh` | `.clang-format`, `.clang-tidy`, `.editorconfig`, `.gitconfig`, `.gitignore_global`, `.tmux.conf`, `kitty/`, `foot/` |
| `install-vimconf.sh` | `init.vim` → `~/.vimrc` + installs vim-plug and plugins |
| `install-zsh.sh` | `.zshrc` + clones zsh-autosuggestions and zsh-syntax-highlighting |

For example:

```bash
./install-env.sh
./install-vimconf.sh
./install-zsh.sh
```

## Uninstall

Corresponding `uninstall-*.sh` scripts remove the symlinks they created:

```bash
./uninstall-env.sh      # remove env/kitty/foot links
./uninstall-vimconf.sh  # remove .vimrc link and ~/.vim
./uninstall-zsh.sh      # remove .zshrc link + shell plugin dirs
```

## License

MIT
