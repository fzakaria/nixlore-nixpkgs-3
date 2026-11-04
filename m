From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dutctl: 1.0.0-alpha.4-unstable-2026-09-29 -> 1.0.0-beta.2-unstable-2026-12-14
Date: Wed, 04 Nov 2026 08:11:08 +0000
Message-ID: <572778.c6625952683@nixpkgs.nixlore.dev>
In-Reply-To: <572778@nixpkgs.nixlore.dev>
References: <572778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572778#issuecomment-6625952683
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104081108._UwiK0gocULwALqbmBhfv0MJTxhCgVYEGbEQKcd_p3s@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 572778`
Commit: [`f1dbe54d8de457a3e10c57cb1785c305881f74a9`](https://github.com/NixOS/nixpkgs/commit/f1dbe54d8de457a3e10c57cb1785c305881f74a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f1dbe54d8de457a3e10c57cb1785c305881f74a9..pull/572778/head))
Merge: [`06a32bc028c8f3e3a64433fb8af1c57e04a11856`](https://github.com/NixOS/nixpkgs/commit/06a32bc028c8f3e3a64433fb8af1c57e04a11856)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41797000095/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6f1mjdddq0npfzy0i10gm25ly7ixwiwp-dutctl-1.0.0-alpha.5-unstable-2026-11-03
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2ca90hnrk1dfxfjjymdj4pbfln2rwyya-dutctl-1.0.0-alpha.5-unstable-2026-11-03
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zxgac9ic9pw2vk0hh4apmrqx7gzhnnqd-dutctl-1.0.0-alpha.5-unstable-2026-11-03
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dutctl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dutctl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dutctl
