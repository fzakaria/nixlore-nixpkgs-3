From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.11] cinny{,-desktop}: 5.0.2 -> 5.0.3
Date: Fri, 18 Dec 2026 01:12:54 +0000
Message-ID: <604013.c7826608087@nixpkgs.nixlore.dev>
In-Reply-To: <604013@nixpkgs.nixlore.dev>
References: <604013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604013#issuecomment-7826608087
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 604013`
Commit: [`a3ae76c3af2424d895a237b5259aafc3ebd85237`](https://github.com/NixOS/nixpkgs/commit/a3ae76c3af2424d895a237b5259aafc3ebd85237) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a3ae76c3af2424d895a237b5259aafc3ebd85237..pull/604013/head))
Merge: [`7fa3190ad33b07048c665d3dcb8294d787410521`](https://github.com/NixOS/nixpkgs/commit/7fa3190ad33b07048c665d3dcb8294d787410521)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/50196700460/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/n961gcl2xbg339vd929ljjhypn089i5q-cinny-unwrapped-5.0.3 \
  /nix/store/897qss82bizr771r7i3gfa00jmv1fxv7-cinny-desktop-5.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/xf2c93kzdp0ydqr1rp0l7wl43fp7a07r-cinny-unwrapped-5.0.3 \
  /nix/store/6jz1kddj1k8bdwp2qyznx2p06z6azz9x-cinny-desktop-5.0.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/rr1ypsiqbkacpap9s95ksjwnx036yhfv-cinny-unwrapped-5.0.3 \
  /nix/store/wrzpmkrli0qzliby08hrfw2x8dc68n7h-cinny-desktop-5.0.3
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- cinny (cinny-unwrapped)
- cinny-desktop

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- cinny (cinny-unwrapped)
- cinny-desktop

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- cinny (cinny-unwrapped)
- cinny-desktop
