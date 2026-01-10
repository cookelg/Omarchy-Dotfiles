NOTE: these all utilize the `--dotfiles` argument.
- meaning that all files and/or directories prepended with `dot-*` will have `dot-` replaced with `.` 
- all stow commands on packages that were stowed originally with the `--dotfiles` argument must also include the `--dotfiles` argument
    - for example: if I create a `hyprland` package using `$ stow --dotfiles hyprland`
    - the command to unstow `hyprland` is `$ stow --dotfiles -D hyprland`

STOW PACKAGES IN THIS DIRECTORY:
- hyprland
    - date initialized: 2026-01-10
- tmux
    - date initialized: 2026-01-10
- nvim
    - date initialized: 2026-01-10
- starship
    - date initialized: 2026-01-10
