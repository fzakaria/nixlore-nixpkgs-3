From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-web-unwrapped, element-desktop: 1.12.33 -> 1.12.38
Date: Sun, 20 Dec 2026 23:14:35 +0000
Message-ID: <592161.c7896496178@nixpkgs.nixlore.dev>
In-Reply-To: <592161@nixpkgs.nixlore.dev>
References: <592161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592161#issuecomment-7896496178
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`248a013`](https://github.com/Defelo/nixpkgs-review-gha/commit/248a013a1e60cb18f6897786390361906cec2404))

Command: `nixpkgs-review pr 592161`
Commit: [`5b842e151834845b47ae93ff497dd11f7aa97b2a`](https://github.com/NixOS/nixpkgs/commit/5b842e151834845b47ae93ff497dd11f7aa97b2a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5b842e151834845b47ae93ff497dd11f7aa97b2a..pull/592161/head))
Merge: [`8660fc72883c181bd2fa2ff24b02a4efb5f3e951`](https://github.com/NixOS/nixpkgs/commit/8660fc72883c181bd2fa2ff24b02a4efb5f3e951)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/50691007883/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/yfyah8d4llfvij7z31n7axnsaw03kyv8-element-web-1.12.38 \
  /nix/store/ri7v00gmxwbsq40x1mzjbwm8x0q92y5m-element-desktop-1.12.38
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/x4y9v8maxrlbcnc7k86wq988wh38hgbj-element-desktop-1.12.38 \
  /nix/store/zkr12274zb3hwpaclchhbyhqcw0y7adr-element-web-1.12.38
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/ll2765878749ari3qxwiwk9jry4rp3z6-element-web-1.12.38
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
:x: 1 package failed to build:

- element-desktop
:white_check_mark: 1 package built:

- element-web (element-web-unwrapped)
