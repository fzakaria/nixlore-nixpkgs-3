From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-pass-cli: 2.8.1 -> 2.8.2
Date: Sat, 19 Dec 2026 22:53:51 +0000
Message-ID: <603706.c7876198281@nixpkgs.nixlore.dev>
In-Reply-To: <603706@nixpkgs.nixlore.dev>
References: <603706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603706#issuecomment-7876198281
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 603706 --tests`
Commit: [`cbb2c64b47e6ffdc6778af04866efd08b2cc92de`](https://github.com/NixOS/nixpkgs/commit/cbb2c64b47e6ffdc6778af04866efd08b2cc92de) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cbb2c64b47e6ffdc6778af04866efd08b2cc92de..pull/603706/head))
Merge: [`46de57e8f2e3319c46b20322a1190e67da3af8ff`](https://github.com/NixOS/nixpkgs/commit/46de57e8f2e3319c46b20322a1190e67da3af8ff)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/50548395254/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/9xgqpr4fjqgr7z09hgc9g661ixnm8cn6-proton-pass-cli-2.8.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/x3f5fmlzjv5wrkhb31lri228bdlvc0ia-proton-pass-cli-2.8.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/5i4vi68nc9kq4glr6c570ni4dkrr7ign-proton-pass-cli-2.8.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- proton-pass-cli

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- proton-pass-cli

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- proton-pass-cli
