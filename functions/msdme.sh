msdme() {
  local _msdme_command _msdme_remote _msdme_branch _msdme_rc _msdme_status

  _msdme_command=${1:-}
  if [ "$_msdme_command" != update ]; then
    printf '%s\n' 'Usage: msdme update [remote] [branch]' >&2
    return 2
  fi
  shift

  if [ "$#" -gt 2 ]; then
    printf '%s\n' 'Usage: msdme update [remote] [branch]' >&2
    return 2
  fi

  _msdme_remote=${1:-origin}
  _msdme_branch=${2:-main}

  if [ -z "${_MSDME_SHELL_DIR-}" ] || [ ! -e "$_MSDME_SHELL_DIR/.git" ]; then
    printf '%s\n' 'msdme: direktori repository msdme-shell tidak ditemukan.' >&2
    return 1
  fi

  command git -C "$_MSDME_SHELL_DIR" pull "$_msdme_remote" "$_msdme_branch" || return $?

  if [ -n "${ZSH_VERSION-}" ]; then
    _msdme_rc="${ZDOTDIR:-$HOME}/.zshrc"
  elif [ -n "${BASH_VERSION-}" ]; then
    _msdme_rc="$HOME/.bashrc"
  else
    printf '%s\n' 'msdme: hanya Bash dan Zsh yang didukung.' >&2
    return 1
  fi

  if [ ! -f "$_msdme_rc" ]; then
    printf 'msdme: file konfigurasi shell tidak ditemukan: %s\n' "$_msdme_rc" >&2
    return 1
  fi

  . "$_msdme_rc"
  _msdme_status=$?
  return "$_msdme_status"
}
