From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topgrade: 18.0.0 -> 18.1.0
Date: Sat, 02 Jan 2027 06:43:28 +0000
Message-ID: <610003.c8301063271@nixpkgs.nixlore.dev>
In-Reply-To: <610003@nixpkgs.nixlore.dev>
References: <610003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610003#issuecomment-8301063271
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`13a455c`](https://github.com/Defelo/nixpkgs-review-gha/commit/13a455c5d5b9f4dca3a5365f74a49aebaf5c7e49))

Command: `nixpkgs-review pr 610003`
Commit: [`a7580447f76e092eaa3e271325aa59db371b0a07`](https://github.com/NixOS/nixpkgs/commit/a7580447f76e092eaa3e271325aa59db371b0a07) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a7580447f76e092eaa3e271325aa59db371b0a07..pull/610003/head))
Merge: [`7ee511eaa7a268db44069e71fea48c36772ef310`](https://github.com/NixOS/nixpkgs/commit/7ee511eaa7a268db44069e71fea48c36772ef310)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/53259046745/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/pz23sc4vzj6mb3jbyh7gzv8kx1ag1ydh-topgrade-18.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/mj6c4pzdm7isbr6rvcglvxnx9y7g3bbp-topgrade-18.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/xa6nvlhllvgpm0mw05nd4h31cnhfl6vy-topgrade-18.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- topgrade

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- topgrade

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- topgrade
