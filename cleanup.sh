#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

TARGETS=(
  "$ROOT_DIR/hyperhdr"
  "$HOME/.hyperhdr"
  "$HOME/.config/hyperhdr"
  "$HOME/.config/HyperHDR"
  "$HOME/.local/share/hyperhdr"
  "$HOME/.cache/hyperhdr"
  "$HOME/.cache/HyperHDR"
  "$HOME/.config/systemd/user/hyperhdr.service"
  "$HOME/.local/share/systemd/user/hyperhdr.service"
)

auto_yes=false
if [[ "${1:-}" == "-y" || "${1:-}" == "--yes" ]]; then
  auto_yes=true
fi

existing=()
for path in "${TARGETS[@]}"; do
  if [[ -e "$path" ]]; then
    existing+=("$path")
  fi
done

if [[ ${#existing[@]} -eq 0 ]]; then
  echo "No existing HyperHDR files/config found."
  exit 0
fi

echo "The following HyperHDR paths will be deleted:"
for path in "${existing[@]}"; do
  echo "  - $path"
done

if ! $auto_yes; then
  echo
  read -r -p "Continue? [y/N] " answer
  if [[ ! "$answer" =~ ^[Yy]$ ]]; then
    echo "Aborted."
    exit 1
  fi
fi

if command -v systemctl >/dev/null 2>&1; then
  systemctl --user disable --now hyperhdr.service >/dev/null 2>&1 || true
  systemctl --user daemon-reload >/dev/null 2>&1 || true
fi

for path in "${existing[@]}"; do
  rm -rf -- "$path"
  echo "Deleted: $path"
done

echo "HyperHDR cleanup complete."
