From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcegit: 2026.21 -> 2026.26
Date: Tue, 20 Oct 2026 06:56:07 +0000
Message-ID: <574243.c6285252594@nixpkgs.nixlore.dev>
In-Reply-To: <574243@nixpkgs.nixlore.dev>
References: <574243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574243#issuecomment-6285252594
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261020065607.BrJddL4W_Zo8IL4b5n_jCUSv2zbhLHwyMTKPoX2mu54@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574243`
Commit: [`8581a3e1907c56c0bca780a7281d01b31fd973b7`](https://github.com/NixOS/nixpkgs/commit/8581a3e1907c56c0bca780a7281d01b31fd973b7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8581a3e1907c56c0bca780a7281d01b31fd973b7..pull/574243/head))
Merge: [`f4825b9f6fd015c271a0aa09d6c7f0484c653462`](https://github.com/NixOS/nixpkgs/commit/f4825b9f6fd015c271a0aa09d6c7f0484c653462)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39382110122/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6xmppmjava772kz4xiblnnn29z46ihfd-sourcegit-2026.22
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i6mwiyzd64124kimif2rg2232n34d6nn-sourcegit-2026.22
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sourcegit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sourcegit

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- sourcegit
