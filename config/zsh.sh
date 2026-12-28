# agar tak perlu ketik "cd .." untuk berpindah ke folder lain
if [ -n "${ZSH_VERSION-}" ]; then
  setopt autocd

  # Tawarkan pemasangan Powerlevel10k satu kali di shell interaktif.
  case $- in
    *i*)
      _msdme_shell_p10k_dir="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k"
      _msdme_shell_p10k_state_dir="${XDG_STATE_HOME:-$HOME/.local/state}/msdme-shell"
      _msdme_shell_p10k_state_file="$_msdme_shell_p10k_state_dir/powerlevel10k-prompted"

      if [ -d "$_msdme_shell_p10k_dir" ]; then
        if [ ! -f "$_msdme_shell_p10k_state_file" ]; then
          mkdir -p "$_msdme_shell_p10k_state_dir" 2>/dev/null && : > "$_msdme_shell_p10k_state_file"
        fi
      elif [ ! -f "$_msdme_shell_p10k_state_file" ]; then
        printf '%s' 'Powerlevel10k belum terpasang. Pasang tema Zsh ini sekarang? [y/N] '
        if IFS= read -r _msdme_shell_p10k_answer && [[ "$_msdme_shell_p10k_answer" == [yY] || "$_msdme_shell_p10k_answer" == [yY][eE][sS] ]]; then
          if command -v git >/dev/null 2>&1; then
            mkdir -p "${_msdme_shell_p10k_dir%/*}" && \
              git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$_msdme_shell_p10k_dir"
            _msdme_shell_p10k_status=$?
            if [ "$_msdme_shell_p10k_status" -eq 0 ]; then
              printf '%s\n' 'Powerlevel10k terpasang. Aktifkan di konfigurasi Oh My Zsh dengan ZSH_THEME="powerlevel10k/powerlevel10k".'
              mkdir -p "$_msdme_shell_p10k_state_dir" 2>/dev/null && : > "$_msdme_shell_p10k_state_file"
            fi
          else
            printf '%s\n' 'msdme-shell: git tidak ditemukan; pemasangan Powerlevel10k dilewati.' >&2
          fi
        else
          mkdir -p "$_msdme_shell_p10k_state_dir" 2>/dev/null && : > "$_msdme_shell_p10k_state_file"
        fi
      fi

      unset _msdme_shell_p10k_dir _msdme_shell_p10k_state_dir _msdme_shell_p10k_state_file
      unset _msdme_shell_p10k_answer _msdme_shell_p10k_status
      ;;
  esac
fi
