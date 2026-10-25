From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yeswiki: 4.6.7 -> 4.8.1
Date: Sun, 25 Oct 2026 06:10:05 +0000
Message-ID: <568720.c6394247262@nixpkgs.nixlore.dev>
In-Reply-To: <568720@nixpkgs.nixlore.dev>
References: <568720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568720#issuecomment-6394247262
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025061005.vTY4e76A2VaHMNQtz9b-9cjkUlpDEVCI9xL4Ec3pqbM@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 568720`
Commit: [`97f2265860c9a8e87db25ccb06dbe8a84ba88299`](https://github.com/NixOS/nixpkgs/commit/97f2265860c9a8e87db25ccb06dbe8a84ba88299) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/97f2265860c9a8e87db25ccb06dbe8a84ba88299..pull/568720/head))
Merge: [`0689307bb2c2c9c7f1feebe4cac87a27ef2f2cee`](https://github.com/NixOS/nixpkgs/commit/0689307bb2c2c9c7f1feebe4cac87a27ef2f2cee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40167616697/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fm0z808v5dias7nn0fi11a1ykyw5gysk-yeswiki-4.7.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vnjhb1l1jv2nj93xrglzdh55xyblgzga-yeswiki-4.7.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0zzgg0vxjn62cd04r1yhjn0j6qgaq00c-yeswiki-4.7.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yeswiki

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yeswiki

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- yeswiki
