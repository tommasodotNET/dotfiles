# Azure VPN on Fedora — private recipe

The complete maintained recipe now lives in the private repository:

**https://github.com/tommasodotNET/fedora-azure-vpn-private**

Pinned recipe commit: `e4295ae904a16253872f2a583d46537758ce9e44`.
The link grants no access. Authenticate as an authorised GitHub user to clone.
Corporate upstream source access is a separate prerequisite; the recipe retrieves
those patches from pinned upstream commits rather than redistributing originals.

## Get the recipe (does not install or activate VPN)

```sh
gh repo clone tommasodotNET/fedora-azure-vpn-private \
  "$HOME/.local/share/azure-vpn-maintenance/recipe"
cd "$HOME/.local/share/azure-vpn-maintenance/recipe"
git checkout --detach e4295ae904a16253872f2a583d46537758ce9e44
```

Read its README and `native/FEDORA45.md` before deliberate build/install steps.
Native NetworkManager + Himmelblau is the primary integration; OpenP2S is an
optional fallback. Do not reconfigure already-working Corellia, run both clients
at once, downgrade security packages, or automatically install on dotfiles setup.

For compatibility, `bash ~/.dotfiles/azure-vpn/setup.sh --help` retrieves the
pinned private recipe if absent and shows optional **OpenP2S** setup help. It does
not install the native VPN. Missing GitHub access or a changed existing checkout
stops the wrapper. No authentication tokens are stored in these dotfiles.

The private recipe excludes company XML, account credentials, caches and logs.
Supply the original XML privately and authenticate anew on a new OS installation.
