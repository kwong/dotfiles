# dotfiles

dotfiles that make my life easier.

Simply clone the repo and symlink the configs (run from the repo root):

```sh
mkdir -p ~/.config && ln -sv "$PWD/zsh" ~/.config/zsh
ln -sv "$PWD/.vimrc" ~
```

Then source `base.zsh` from your machine-local `~/.zshrc`:

```sh
[[ -f "$HOME/.config/zsh/base.zsh" ]] && source "$HOME/.config/zsh/base.zsh"
```

Note that zsh plugins need to be saved in `~/.zsh/plugins`.
