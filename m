From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dutctl: 1.0.0-alpha.4-unstable-2026-09-29 -> 1.0.0-beta.2-unstable-2026-12-14
Date: Tue, 20 Oct 2026 15:42:57 +0000
Message-ID: <572778.c6294848816@nixpkgs.nixlore.dev>
In-Reply-To: <572778@nixpkgs.nixlore.dev>
References: <572778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572778#issuecomment-6294848816
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261020154257.SVJ02wh9DJwDh65LqknbyyyGixYxg-NcUNBRRHEPbng@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572778`
Commit: [`beb1f9758a80d066e3c563552f8a373c1de986b9`](https://github.com/NixOS/nixpkgs/commit/beb1f9758a80d066e3c563552f8a373c1de986b9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/beb1f9758a80d066e3c563552f8a373c1de986b9..pull/572778/head))
Merge: [`36c67e9e0ed5fe6e8d8a2a5b75e1b7cd69e82dfd`](https://github.com/NixOS/nixpkgs/commit/36c67e9e0ed5fe6e8d8a2a5b75e1b7cd69e82dfd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39450041800/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fcxhvk5qcij86xnm3nnn8pdm1ny9l6ly-dutctl-1.0.0-alpha.5-unstable-2026-10-06
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9jxh6s5i4k07dz3wx5j3g3qwyi96pla9-dutctl-1.0.0-alpha.5-unstable-2026-10-06
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nhbfdylgij0zsydvqj4h801fhfzxdpvk-dutctl-1.0.0-alpha.5-unstable-2026-10-06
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
