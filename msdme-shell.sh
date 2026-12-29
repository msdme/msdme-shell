# Load the shell configuration files shipped in this directory.
# Compatible with Bash and Zsh; source this file from ~/.bashrc or ~/.zshrc.

if [ -n "${BASH_VERSION-}" ]; then
  _msdme_shell_source=${BASH_SOURCE[0]}
elif [ -n "${ZSH_VERSION-}" ]; then
  _msdme_shell_source=${(%):-%x}
else
  printf '%s\n' 'msdme-shell: only Bash and Zsh are supported.' >&2
  return 1 2>/dev/null || exit 1
fi

_msdme_shell_dir=${_msdme_shell_source%/*}
if [ "$_msdme_shell_dir" = "$_msdme_shell_source" ]; then
  _msdme_shell_dir=.
fi
_msdme_shell_dir=$(CDPATH= cd -P "$_msdme_shell_dir" 2>/dev/null && pwd -P) || {
  printf 'msdme-shell: cannot find its directory: %s\n' "$_msdme_shell_source" >&2
  unset _msdme_shell_source _msdme_shell_dir
  return 1 2>/dev/null || exit 1
}

# Keep the resolved checkout path available to functions such as `msdme update`.
_MSDME_SHELL_DIR=$_msdme_shell_dir

_msdme_shell_load_dir() {
  local _msdme_shell_load_dir_path _msdme_shell_file
  _msdme_shell_load_dir_path=$1

  if [ -n "${ZSH_VERSION-}" ]; then
    for _msdme_shell_file in "$_msdme_shell_load_dir_path"/*.sh(N); do
      [ -f "$_msdme_shell_file" ] || continue
      . "$_msdme_shell_file" || return $?
    done
  else
    for _msdme_shell_file in "$_msdme_shell_load_dir_path"/*.sh; do
      [ -f "$_msdme_shell_file" ] || continue
      . "$_msdme_shell_file" || return $?
    done
  fi
}

for _msdme_shell_subdir in config functions aliases; do
  _msdme_shell_load_dir "$_msdme_shell_dir/$_msdme_shell_subdir" || {
    _msdme_shell_status=$?
    unset -f _msdme_shell_load_dir 2>/dev/null || unset _msdme_shell_load_dir
    unset _msdme_shell_source _msdme_shell_dir _msdme_shell_subdir
    return "$_msdme_shell_status" 2>/dev/null || exit "$_msdme_shell_status"
  }
done

unset -f _msdme_shell_load_dir 2>/dev/null || unset _msdme_shell_load_dir
unset _msdme_shell_source _msdme_shell_dir _msdme_shell_subdir
