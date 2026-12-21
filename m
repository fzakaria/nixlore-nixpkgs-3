From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] obfs4: 0.10.1 -> 0.10.2
Date: Mon, 21 Dec 2026 17:50:51 +0000
Message-ID: <605613.c7921402448@nixpkgs.nixlore.dev>
In-Reply-To: <605613@nixpkgs.nixlore.dev>
References: <605613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605613#issuecomment-7921402448
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`641e704`](https://github.com/Defelo/nixpkgs-review-gha/commit/641e70486d2a632a09e0256e065982b0489490a8))

Command: `nixpkgs-review pr 605613 --tests`
Commit: [`ba4ce5a83caea8094812b36d5c2e8b716c2e7bd5`](https://github.com/NixOS/nixpkgs/commit/ba4ce5a83caea8094812b36d5c2e8b716c2e7bd5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ba4ce5a83caea8094812b36d5c2e8b716c2e7bd5..pull/605613/head))
Merge: [`c930ff9fb7461fab903369e2fbcae4d757d64682`](https://github.com/NixOS/nixpkgs/commit/c930ff9fb7461fab903369e2fbcae4d757d64682)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/50861129924/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/500isyhvbkqzbpk9lqgv9b5mh2msrnrd-tractor-5.2.0-dist \
  /nix/store/j0wgvl03dx97g4mm6rwljabmnqi7g88w-carburetor-5.1.1 \
  /nix/store/9vmx4919lazb01mm11n9jagxkz8xlknm-onionshare-cli-2.7.2 \
  /nix/store/hv4xap0fzj31gp2783693mjh3ipjv62k-onionshare-cli-2.7.2-dist \
  /nix/store/vc5vnps1nny04vl8lwqkvcrbfg9f8zmg-onionshare-2.7.2 \
  /nix/store/brn75246gpw2bwgnp8wl98nlqns379cx-z-library-desktop-3.2.1 \
  /nix/store/lkh7vy428rigcbrb4gxk9aki8m7535yh-ivpn-ui-3.16.1 \
  /nix/store/98shhza2bsl0ywr55x5cg6kw1zak5g4k-onionshare-2.7.2-dist \
  /nix/store/d68d6pv5ixj26m72igznbjpglih5h59n-ivpn-service-3.16.1 \
  /nix/store/ibm42yj7dd1n7slqnj4hvb6xzkafyn8y-tractor-5.2.0 \
  /nix/store/rf37dyylm730igwncx5hvlar8xwnrvkl-obfs4-0.10.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/10y9jnja163dwx9av45jcp7rrdzjqd48-obfs4-0.10.2 \
  /nix/store/7pqkg8knvn2g5dkmp85vrr5lnykl02pa-onionshare-cli-2.7.2-dist \
  /nix/store/jin8mhvk7riwkcmmlyxmrgh2v1l6ggd3-ivpn-service-3.16.1 \
  /nix/store/7z8gdry609a2ackvnl5ninnv7xjmyhbf-tractor-5.2.0 \
  /nix/store/1gkjfmmx6gal61m6l9s8hqbkv6p5xp6i-tractor-5.2.0-dist \
  /nix/store/msg389jxkhvbd5lhjnz03mq037vsk14g-onionshare-2.7.2-dist \
  /nix/store/ac0n2csgc24byicyvmrqnjr9jxjfm5vd-onionshare-2.7.2 \
  /nix/store/assds0j4kch3qd86srf3ijipcq69l5h9-z-library-desktop-3.2.1 \
  /nix/store/ql9f0iqyzy667f2813cq8l92asdvy20s-carburetor-5.1.1 \
  /nix/store/33zhh1d3zm3xha5ldw9j0mxw08v5wdjw-onionshare-cli-2.7.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3yi079vmh236kpq7cl4acy1vsakh7rcc-onionshare-cli-2.7.2-dist \
  /nix/store/icpzr6r8x525lrx7kwb7k80qjyx4qfia-onionshare-cli-2.7.2 \
  /nix/store/flyc5g26w8dxh287iviia3skcnmsp38r-obfs4-0.10.2
```
---
### `x86_64-linux`
:white_check_mark: 8 packages built:

- ivpn-service
- obfs4
- onionshare
- carburetor
- onionshare-gui (onionshare.tests.onionshare-gui)
- tractor
- ivpn-ui
- z-library-desktop

---
### `aarch64-linux`
:white_check_mark: 7 packages built:

- obfs4
- ivpn-service
- onionshare
- carburetor
- tractor
- onionshare-gui (onionshare.tests.onionshare-gui)
- z-library-desktop

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 1 package marked as broken and skipped:

- onionshare.tests.onionshare-gui
:white_check_mark: 2 packages built:

- obfs4
- onionshare
