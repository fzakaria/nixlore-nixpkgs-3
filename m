From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: 3.8.2 -> 3.9.1
Date: Sat, 26 Dec 2026 14:29:18 +0000
Message-ID: <607257.c8095363334@nixpkgs.nixlore.dev>
In-Reply-To: <607257@nixpkgs.nixlore.dev>
References: <607257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607257#issuecomment-8095363334
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 607257`
Commit: [`fd167852061834c1813d9379ae2d0255b3cb014b`](https://github.com/NixOS/nixpkgs/commit/fd167852061834c1813d9379ae2d0255b3cb014b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fd167852061834c1813d9379ae2d0255b3cb014b..pull/607257/head))
Merge: [`05a24643e6ba655c22bfc4d6172e25c58c06802d`](https://github.com/NixOS/nixpkgs/commit/05a24643e6ba655c22bfc4d6172e25c58c06802d)

Triggered by @mtul0729 (52401682)
Logs: https://github.com/mtul0729/nixpkgs-review-gha/actions/runs/51960673699/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/gnin6p3myq8lwvz6wvzikml4gd4d519k-siyuan-3.9.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/zlayr4815ca94b0d389dz78jkhvl51p3-siyuan-3.9.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- siyuan

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- siyuan
