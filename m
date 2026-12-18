From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-web-unwrapped, element-desktop: 1.12.33 -> 1.12.38
Date: Fri, 18 Dec 2026 15:24:32 +0000
Message-ID: <592161.c7844834983@nixpkgs.nixlore.dev>
In-Reply-To: <592161@nixpkgs.nixlore.dev>
References: <592161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592161#issuecomment-7844834983
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`248a013`](https://github.com/Defelo/nixpkgs-review-gha/commit/248a013a1e60cb18f6897786390361906cec2404))

Command: `nixpkgs-review pr 592161`
Commit: [`b3664789885d8bf8ea97e150bb7514099b61215e`](https://github.com/NixOS/nixpkgs/commit/b3664789885d8bf8ea97e150bb7514099b61215e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b3664789885d8bf8ea97e150bb7514099b61215e..pull/592161/head))
Merge: [`4bbee0dd4476deb302329c3c4571c05cddb93d52`](https://github.com/NixOS/nixpkgs/commit/4bbee0dd4476deb302329c3c4571c05cddb93d52)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/50321530648/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/nq5psa5ijp8i6l7hbpkibqx4d2gw8fzr-element-web-1.12.38 \
  /nix/store/qxqym654mla641pbwpqh11j15ai6iny4-element-desktop-1.12.38
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/y2yw4ih2c6y7w80yzvpyz8fbhhq5s7a8-element-desktop-1.12.38 \
  /nix/store/hal47695rsq91avb2fv7775cl52w49rp-element-web-1.12.38
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- element-web (element-web-unwrapped)
- element-desktop

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- element-web (element-web-unwrapped)
- element-desktop

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- element-desktop
- element-web (element-web-unwrapped)
