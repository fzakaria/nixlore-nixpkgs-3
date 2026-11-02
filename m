From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-tar: 0-unstable-2026-11-09 -> 0-unstable-2026-12-15
Date: Mon, 02 Nov 2026 10:18:11 +0000
Message-ID: <547913.c6574649773@nixpkgs.nixlore.dev>
In-Reply-To: <547913@nixpkgs.nixlore.dev>
References: <547913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547913#issuecomment-6574649773
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261102101811.RCbzh0JJsw4umRoPlkkkReMCL2k2rPozekilKBMMJQk@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 547913`
Commit: [`17086649f5e20bb8d2c0224e373dc1660c45b779`](https://github.com/NixOS/nixpkgs/commit/17086649f5e20bb8d2c0224e373dc1660c45b779) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/17086649f5e20bb8d2c0224e373dc1660c45b779..pull/547913/head))
Merge: [`5487daf174f996cc38b23e3819c82cdf0f02cbf3`](https://github.com/NixOS/nixpkgs/commit/5487daf174f996cc38b23e3819c82cdf0f02cbf3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41425907601/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k7n9d7h0qvnx45s649m5ns18y3pvq1k9-uutils-tar-0-unstable-2026-11-01
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l0b1v3k1v5jg5zsl9jpkdwzwp6gbikvs-uutils-tar-0-unstable-2026-11-01
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s5v3rlvq35hci15v6lz378j3cp6rq2wg-uutils-tar-0-unstable-2026-11-01
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- uutils-tar

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- uutils-tar

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- uutils-tar
