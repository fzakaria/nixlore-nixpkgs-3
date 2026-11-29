From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pscale: 0.353.0 -> 0.367.0
Date: Sun, 29 Nov 2026 00:27:49 +0000
Message-ID: <594721.c7248129429@nixpkgs.nixlore.dev>
In-Reply-To: <594721@nixpkgs.nixlore.dev>
References: <594721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594721#issuecomment-7248129429
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129002749.Qc_Z4NXIGxcfUuwLI7EC_FZtcQh5mbnbjYXtE4sOXl4@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594721`
Commit: [`20247904654631001a867d02ae3c3673181366a3`](https://github.com/NixOS/nixpkgs/commit/20247904654631001a867d02ae3c3673181366a3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/20247904654631001a867d02ae3c3673181366a3..pull/594721/head))
Merge: [`04c7f52ea87a819e19a6e309786787793a13ae69`](https://github.com/NixOS/nixpkgs/commit/04c7f52ea87a819e19a6e309786787793a13ae69)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46204769336/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8h8im878cdy05l34zhd0gznk45q991xm-pscale-0.357.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mvvhrzc3g8daz9czhpiw4zrxkvd4yx54-pscale-0.357.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x0xkjdcjhjbml5dmm356fl0979xcbvk0-pscale-0.357.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pscale

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pscale

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pscale
