From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-tar: 0-unstable-2026-11-09 -> 0-unstable-2026-12-15
Date: Fri, 23 Oct 2026 14:57:18 +0000
Message-ID: <547913.c6367824294@nixpkgs.nixlore.dev>
In-Reply-To: <547913@nixpkgs.nixlore.dev>
References: <547913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547913#issuecomment-6367824294
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023145718.jpz1kSwK1wyIl9XxSCSduDgNpg54RezVTFISyhNr6ZI@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 547913`
Commit: [`3d66a9f7ce690ce6f3940d8c781a291b995a8db8`](https://github.com/NixOS/nixpkgs/commit/3d66a9f7ce690ce6f3940d8c781a291b995a8db8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3d66a9f7ce690ce6f3940d8c781a291b995a8db8..pull/547913/head))
Merge: [`7337b2d30e9477cc1d10aa420d85d08e88cf3c46`](https://github.com/NixOS/nixpkgs/commit/7337b2d30e9477cc1d10aa420d85d08e88cf3c46)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39971163423/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gld970n4m9ys0pf93adsl06n8a4m7sn6-uutils-tar-0-unstable-2026-10-18
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a9s6i20nn85lfn2w9xwxw9l3v9jhd6iv-uutils-tar-0-unstable-2026-10-18
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nf4cshmawj8xbz362yr6p91l68b5qkpk-uutils-tar-0-unstable-2026-10-18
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
