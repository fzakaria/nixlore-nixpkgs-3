From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usque: 4.2.1 -> 5.0.0
Date: Wed, 30 Dec 2026 15:25:59 +0000
Message-ID: <609380.c8225647896@nixpkgs.nixlore.dev>
In-Reply-To: <609380@nixpkgs.nixlore.dev>
References: <609380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609380#issuecomment-8225647896
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 609380`
Commit: [`747926c79ff7dcb8fe0d4aa5d17cd00729ab983a`](https://github.com/NixOS/nixpkgs/commit/747926c79ff7dcb8fe0d4aa5d17cd00729ab983a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/747926c79ff7dcb8fe0d4aa5d17cd00729ab983a..pull/609380/head))
Merge: [`9c52b87e9c1f14dd8edd61e9b6eed71b514e4dff`](https://github.com/NixOS/nixpkgs/commit/9c52b87e9c1f14dd8edd61e9b6eed71b514e4dff)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/52732519946/attempts/15

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/g2ihwyl598mv7pxaipnr6rnrfvlzbg7c-usque-5.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/8r0j90ip2i5cy14djdaaz9fsdxhrzj64-usque-5.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- usque

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- usque

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- usque
