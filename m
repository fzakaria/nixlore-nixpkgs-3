From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-conduit: 0.10.17 -> 0.10.18
Date: Sat, 26 Dec 2026 08:12:33 +0000
Message-ID: <607546.c8088393676@nixpkgs.nixlore.dev>
In-Reply-To: <607546@nixpkgs.nixlore.dev>
References: <607546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607546#issuecomment-8088393676
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 607546`
Commit: [`f129a696a8575507a96e0a4c74635f6a33338e70`](https://github.com/NixOS/nixpkgs/commit/f129a696a8575507a96e0a4c74635f6a33338e70) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f129a696a8575507a96e0a4c74635f6a33338e70..pull/607546/head))
Merge: [`a803735909c32b2d241e660e6f634621c7ee378f`](https://github.com/NixOS/nixpkgs/commit/a803735909c32b2d241e660e6f634621c7ee378f)

Logs: https://github.com/Vonfry/nixpkgs-review-gha/actions/runs/51916433575/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vonfry-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vonfry-nixpkgs-review.cachix.org-1:uFeNq5O9aboWs5/u62APA8ODSuYMUiUFI8iAzh2wYjs=
  ' \
  /nix/store/170fqmgkzbchdp6mldnc1ng5720qzncx-matrix-conduit-0.10.18
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vonfry-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vonfry-nixpkgs-review.cachix.org-1:uFeNq5O9aboWs5/u62APA8ODSuYMUiUFI8iAzh2wYjs=
  ' \
  /nix/store/v5fkf8gwf5n5mj7vgcrx92iyiicflb4n-matrix-conduit-0.10.18
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vonfry-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vonfry-nixpkgs-review.cachix.org-1:uFeNq5O9aboWs5/u62APA8ODSuYMUiUFI8iAzh2wYjs=
  ' \
  /nix/store/fwpvqlh5jfps207x364gyrx6dxzgi6n2-matrix-conduit-0.10.18
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- matrix-conduit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- matrix-conduit

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- matrix-conduit
