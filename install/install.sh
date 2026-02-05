#!/usr/bin/env bash
set -euo pipefail

PREFIX_BIN="/usr/local/bin"
PREFIX_LIB="/usr/local/lib/haha-toolbox"
PREFIX_MAN="/usr/local/share/man/man1"

usage() {
  cat <<USAGE
haha-toolbox installer

Usage:
  sudo ./install.sh install
  sudo ./install.sh uninstall
USAGE
}

cmd="${1:-}"
[ -z "$cmd" ] && { usage; exit 1; }

install_all() {
  echo "[INFO] Installing haha-toolbox..."

  mkdir -p "$PREFIX_BIN" "$PREFIX_LIB" "$PREFIX_MAN"

  # sync all tools
  rsync -a --delete ./tools/ "$PREFIX_LIB/tools/"

  echo "[INFO] Linking tools to $PREFIX_BIN"

  # auto-detect tools
  find "$PREFIX_LIB/tools" -mindepth 2 -maxdepth 2 -type f -executable | while read -r bin; do
    name="$(basename "$bin")"
    ln -sf "$bin" "$PREFIX_BIN/$name"
    echo "  + $name"
  done

  echo "[INFO] Installing man pages"

  if ls ./man/*.1 >/dev/null 2>&1; then
    install -m 0644 ./man/*.1 "$PREFIX_MAN/"
  fi

  command -v mandb >/dev/null 2>&1 && mandb >/dev/null 2>&1 || true

  echo "[OK] Installed successfully."
}

uninstall_all() {
  echo "[INFO] Uninstalling haha-toolbox..."

  if [ -d "$PREFIX_LIB/tools" ]; then
    find "$PREFIX_LIB/tools" -mindepth 2 -maxdepth 2 -type f -executable | while read -r bin; do
      name="$(basename "$bin")"
      rm -f "$PREFIX_BIN/$name"
      echo "  - $name"
    done
  fi

  rm -rf "$PREFIX_LIB"
  rm -f "$PREFIX_MAN"/*.1

  command -v mandb >/dev/null 2>&1 && mandb >/dev/null 2>&1 || true
  echo "[OK] Uninstalled."
}

case "$cmd" in
  install) install_all ;;
  uninstall) uninstall_all ;;
  -h|--help|help) usage ;;
  *)
    echo "[ERR] Unknown command: $cmd"
    usage
    exit 1
    ;;
esac

