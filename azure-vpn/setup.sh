#!/usr/bin/env bash
# Optional OpenP2S setup only. Never called by recursive dotfiles bootstrap.
set -euo pipefail
repo=tommasodotNET/fedora-azure-vpn-private
commit=3e80c4168b9bf0ecd99530e96bb292ac46adaf47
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
