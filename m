From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karate: 2.1.1 -> 2.1.5
Date: Fri, 30 Oct 2026 20:57:34 +0000
Message-ID: <552573.c6533307799@nixpkgs.nixlore.dev>
In-Reply-To: <552573@nixpkgs.nixlore.dev>
References: <552573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552573#issuecomment-6533307799
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030205734.Jx5nnS_PGIx2a6UXQuEWYa-32RVNa5ceGAArZRG2rtA@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 552573`
Commit: [`8b066d0d3e43e66e10457589e8a8e79ab402a371`](https://github.com/NixOS/nixpkgs/commit/8b066d0d3e43e66e10457589e8a8e79ab402a371) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8b066d0d3e43e66e10457589e8a8e79ab402a371..pull/552573/head))
Merge: [`52cb5701ed0a63b87e8cad00a981aba441215220`](https://github.com/NixOS/nixpkgs/commit/52cb5701ed0a63b87e8cad00a981aba441215220)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41126431872/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ddgynf114b1y8msawivbmfs503al4ykb-karate-2.1.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yx3ii0mbcda1pn5s2qbq005vjf137a1h-karate-2.1.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pd91fvag9b4cx3r65i19cqik0ywzmsrx-karate-2.1.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- karate

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- karate

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- karate
