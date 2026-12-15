From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-ide: 2.9.0 -> 2.10.0
Date: Tue, 15 Dec 2026 21:41:42 +0000
Message-ID: <602845.c7750772783@nixpkgs.nixlore.dev>
In-Reply-To: <602845@nixpkgs.nixlore.dev>
References: <602845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602845#issuecomment-7750772783
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 602845`
Commit: [`7be69f45675f4089d058053e13b03cb8b4817008`](https://github.com/NixOS/nixpkgs/commit/7be69f45675f4089d058053e13b03cb8b4817008) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7be69f45675f4089d058053e13b03cb8b4817008..pull/602845/head))
Merge: [`e07f659dca6704c91226a3f8a9521c3c97279c21`](https://github.com/NixOS/nixpkgs/commit/e07f659dca6704c91226a3f8a9521c3c97279c21)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/49652116342/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/i00yddyazjycjqp1pj6rcgn0lw40xvrr-antigravity-ide-2.10.0 \
  /nix/store/a1bzngp7pzyj4k2ijag4y4l0996p7mcf-antigravity-ide-2.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/l1q04hikbrsjpm7kn15fvg5ym2xdh9di-antigravity-ide-2.10.0 \
  /nix/store/0amf6c4h5j0j5wag9m8413kking2hcgv-antigravity-ide-2.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/m3gwk59rc3j2qvjv3axpmyy1lg66dy3x-antigravity-ide-2.10.0
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- antigravity-ide
- antigravity-ide-fhs

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- antigravity-ide
- antigravity-ide-fhs

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- antigravity-ide
