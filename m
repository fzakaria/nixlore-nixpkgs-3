From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xlights: 2026.18 -> 2026.22
Date: Tue, 03 Nov 2026 04:02:32 +0000
Message-ID: <582457.c6595128355@nixpkgs.nixlore.dev>
In-Reply-To: <582457@nixpkgs.nixlore.dev>
References: <582457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582457#issuecomment-6595128355
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261103040232.wnt181nGRPjL-YephBRsJ49oibWWewtT71SuQ1ixLZ0@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582457`
Commit: [`ebb016e96f43645499ba544d98f09aa5b32e2930`](https://github.com/NixOS/nixpkgs/commit/ebb016e96f43645499ba544d98f09aa5b32e2930) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ebb016e96f43645499ba544d98f09aa5b32e2930..pull/582457/head))
Merge: [`c393663320617a8d517246056c6acee7898eba3d`](https://github.com/NixOS/nixpkgs/commit/c393663320617a8d517246056c6acee7898eba3d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41575496665/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hkkncqjyc6gj37yahrphr9c6fkxlh8kj-xlights-2026.19
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d4bg0hdcvcymvrbff3l4jk0bm8gf1nm8-xlights-2026.19
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xlights

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xlights
