From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-swagger: 0.36.6 -> 0.37.0
Date: Tue, 03 Nov 2026 09:12:04 +0000
Message-ID: <581555.c6599691752@nixpkgs.nixlore.dev>
In-Reply-To: <581555@nixpkgs.nixlore.dev>
References: <581555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581555#issuecomment-6599691752
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261103091204.UVGIzVjza4tNfOZL1ntlNjtkK2Bdkjl0iWTe-yljilA@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581555`
Commit: [`8348000566329c0902d6a6be0cb275790e771b2f`](https://github.com/NixOS/nixpkgs/commit/8348000566329c0902d6a6be0cb275790e771b2f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8348000566329c0902d6a6be0cb275790e771b2f..pull/581555/head))
Merge: [`e2ebcb89d56353f6bfd95c6093739e0087aa3b5f`](https://github.com/NixOS/nixpkgs/commit/e2ebcb89d56353f6bfd95c6093739e0087aa3b5f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41607226856/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l03dz35xbkhfx26dnqckh15clcd5av0a-go-swagger-0.36.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/15jww8x32v6l84mbq4jkp0r37i63svrk-go-swagger-0.36.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9rjpn0fmga2vq8924fvs13djkb8zhs44-go-swagger-0.36.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- go-swagger

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- go-swagger

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- go-swagger
