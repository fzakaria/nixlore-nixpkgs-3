From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] better-adb-sync: fix pname to match dist metadata
Date: Sun, 27 Dec 2026 16:09:40 +0000
Message-ID: <608027.c8124636613@nixpkgs.nixlore.dev>
In-Reply-To: <608027@nixpkgs.nixlore.dev>
References: <608027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608027#issuecomment-8124636613
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 608027`
Commit: [`c4973c503d8b2d383d2fa01ab7dba06f72cb7d01`](https://github.com/NixOS/nixpkgs/commit/c4973c503d8b2d383d2fa01ab7dba06f72cb7d01) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c4973c503d8b2d383d2fa01ab7dba06f72cb7d01..pull/608027/head))
Merge: [`f2b2f613b5cbbbdffc8a268b566d1665ed441bc9`](https://github.com/NixOS/nixpkgs/commit/f2b2f613b5cbbbdffc8a268b566d1665ed441bc9)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/52107764587/attempts/3

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/c2x29l60f9q13fnw6i42kpa6ifmj2g57-betteradbsync-1.4.0-dist \
  /nix/store/gzz6p4576x408xzlpgin471ypcidd6dk-betteradbsync-1.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/8b03x6ilsrqrwgs13f6bg20ypj67hyzc-betteradbsync-1.4.0 \
  /nix/store/6k34j9i1f2mfwyh8kfl1hvzqk5zr1wqn-betteradbsync-1.4.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/qg1hizlwxlhibblnzd26j2y5mb2h8msq-betteradbsync-1.4.0 \
  /nix/store/6yzga8ykj5hpfrcvsy2h8xnj8kjivzxd-betteradbsync-1.4.0-dist
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- better-adb-sync

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- better-adb-sync

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- better-adb-sync
