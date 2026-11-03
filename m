From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny-dfr: 0.3.7 -> 0.3.9
Date: Tue, 03 Nov 2026 05:50:26 +0000
Message-ID: <580985.c6596509955@nixpkgs.nixlore.dev>
In-Reply-To: <580985@nixpkgs.nixlore.dev>
References: <580985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580985#issuecomment-6596509955
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261103055026.ILcQM7YTo_HzddXEv1BGBXU9LAWk8Q67cxTkaqAOPAQ@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580985`
Commit: [`327fd17b1335dcab641f0e7e428c499aaa7fa361`](https://github.com/NixOS/nixpkgs/commit/327fd17b1335dcab641f0e7e428c499aaa7fa361) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/327fd17b1335dcab641f0e7e428c499aaa7fa361..pull/580985/head))
Merge: [`824b42f20a907d246d2fac48d2a67282bd7de55b`](https://github.com/NixOS/nixpkgs/commit/824b42f20a907d246d2fac48d2a67282bd7de55b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41585898550/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c5nn9amim3ivnm2cfammxaa6yz20a89g-tiny-dfr-0.3.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hgm4bv3n89wspq17p42d8m8zf14cb06p-tiny-dfr-0.3.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tiny-dfr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tiny-dfr
