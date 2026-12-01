#!/usr/bin/env bash
# Optional OpenP2S setup only. Never called by recursive dotfiles bootstrap.
set -euo pipefail
repo=tommasodotNET/fedora-azure-vpn-private
commit=e4295ae904a16253872f2a583d46537758ce9e44
dest="$HOME/.local/share/azure-vpn-maintenance/recipe"
if [[ ! -e $dest && ! -L $dest ]]; then
  mkdir -p -- "$(dirname -- "$dest")"
  gh repo clone "$repo" "$dest" -- --no-checkout
  git -C "$dest" checkout --detach "$commit"
fi
[[ -d $dest/.git && $(git -C "$dest" rev-parse HEAD) == "$commit" ]] || {
  echo 'Existing recipe differs from the pinned commit. Review it manually; refusing to replace.' >&2; exit 1;
}
[[ -z $(git -C "$dest" status --porcelain) ]] || {
  echo 'Recipe has local changes. Preserve/review them before running setup.' >&2; exit 1;
}
exec bash "$dest/setup.sh" "$@"
