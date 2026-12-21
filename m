From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halloy: use upstream desktop file
Date: Mon, 21 Dec 2026 00:11:41 +0000
Message-ID: <602593.c7897340618@nixpkgs.nixlore.dev>
In-Reply-To: <602593@nixpkgs.nixlore.dev>
References: <602593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602593#issuecomment-7897340618
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 602593`
Commit: [`950b1e8e9579b041403b686edb852a614a362cd8`](https://github.com/NixOS/nixpkgs/commit/950b1e8e9579b041403b686edb852a614a362cd8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/950b1e8e9579b041403b686edb852a614a362cd8..pull/602593/head))
Merge: [`23c9073a26837d7af20a0289d1f8fb149ba7e297`](https://github.com/NixOS/nixpkgs/commit/23c9073a26837d7af20a0289d1f8fb149ba7e297)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/50697287683/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/c2mriv4mqcm2icyvllkhgd8ak0xhl12l-halloy-2026.10.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/v48x7vgfz2z0yl46yvmqmbxlwiw29gcy-halloy-2026.10.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/9g0sxp831gn5739vwb144abp48kvl73x-halloy-2026.10.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- halloy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- halloy

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- halloy
