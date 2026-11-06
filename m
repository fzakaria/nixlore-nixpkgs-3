From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testkube: 2.14.0 -> 2.17.0
Date: Fri, 06 Nov 2026 03:33:04 +0000
Message-ID: <582970.c6676140387@nixpkgs.nixlore.dev>
In-Reply-To: <582970@nixpkgs.nixlore.dev>
References: <582970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582970#issuecomment-6676140387
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261106033304.IVhDasEd67AOKGq37ACmaf96V5GioI4aVahjON2jZhE@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 582970`
Commit: [`b9f1ba98834a021f40fba372b0f8f8a79c47aff4`](https://github.com/NixOS/nixpkgs/commit/b9f1ba98834a021f40fba372b0f8f8a79c47aff4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b9f1ba98834a021f40fba372b0f8f8a79c47aff4..pull/582970/head))
Merge: [`4834020ca252d2daaead9f4cf07d214e92cbe9b0`](https://github.com/NixOS/nixpkgs/commit/4834020ca252d2daaead9f4cf07d214e92cbe9b0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42156285334/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gbq8d83xjw9i92j9jfmh260gkmlia7xh-testkube-2.15.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8gwjznzpddfjw94scxqllcx2av117y47-testkube-2.15.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6v3ip0ajfi1wrpj72q47wg996mwdmcb6-testkube-2.15.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- testkube

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- testkube

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- testkube
