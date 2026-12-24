if [[ -x /usr/bin/pyenv || -x $HOME/.pyenv/bin/pyenv ]] ; then
  export PYENV_ROOT="$HOME/.pyenv"
  export PATH="$PYENV_ROOT/bin:$PATH"
  eval "$(pyenv init --path)"
fi

if [[ -z $WAYLAND_DISPLAY && $XDG_VTNR -eq 1 ]]; then
  export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket"
  exec niri --session > "$HOME/.cache/niri.log" 2>&1
fi
