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
