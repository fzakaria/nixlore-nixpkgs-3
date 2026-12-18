From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] incus-ui-canonical: 0.23.1.2 -> 0.23.1.3
Date: Fri, 18 Dec 2026 20:48:41 +0000
Message-ID: <604389.c7852946216@nixpkgs.nixlore.dev>
In-Reply-To: <604389@nixpkgs.nixlore.dev>
References: <604389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604389#issuecomment-7852946216
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 604389`
Commit: [`ba31114d9001765bf50ce53713774e8ea8eaadf3`](https://github.com/NixOS/nixpkgs/commit/ba31114d9001765bf50ce53713774e8ea8eaadf3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ba31114d9001765bf50ce53713774e8ea8eaadf3..pull/604389/head))
Merge: [`951035056b321976647f9a56bc6f60a6ed00a011`](https://github.com/NixOS/nixpkgs/commit/951035056b321976647f9a56bc6f60a6ed00a011)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/50384763738/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/p90l8mschya18sxjrhv4hn441k1ql0d5-incus-ui-canonical-0.23.1.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/98ngmq08rkcl22ykj8kgkrxpryc7c4fx-incus-ui-canonical-0.23.1.3
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- incus-ui-canonical

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- incus-ui-canonical
