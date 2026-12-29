# msdme-shell

Load the shell setup from this directory with one line in `~/.zshrc` or
`~/.bashrc`:

```sh
source /path/to/msdme-shell/msdme-shell.sh
```

The entry point works with Bash and Zsh and resolves its own directory, so it
can be sourced from any current working directory. It loads `*.sh` files in
this order:

1. `config/` for environment variables and shell settings
2. `functions/` for shell functions
3. `aliases/` for aliases

Files in each folder are loaded alphabetically. Add a `.sh` file to the folder
that matches its purpose; empty folders are fine.

On the first interactive Zsh startup, the configuration offers to install the
Powerlevel10k theme under `${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes`.
The choice is saved under `${XDG_STATE_HOME:-$HOME/.local/state}/msdme-shell`,
so the prompt is shown once. If installed, enable it in the Oh My Zsh settings
with `ZSH_THEME="powerlevel10k/powerlevel10k"`.

## Update konfigurasi

Jalankan `msdme update` untuk menarik perubahan terbaru dari branch `main` pada
remote `origin`, lalu memuat ulang konfigurasi shell yang sedang aktif.
Remote dan branch bisa ditentukan secara opsional:

```sh
msdme update                 # setara dengan git pull origin main
msdme update upstream main
```

Perintah `git pull` dijalankan dari repository msdme-shell, terlepas dari
direktori kerja saat ini. Setelah pull berhasil, Zsh memuat `~/.zshrc`
(mengikuti `$ZDOTDIR` jika disetel) dan Bash memuat `~/.bashrc`.
