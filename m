From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jfrog-cli: 2.131.0 -> 2.138.1
Date: Sat, 21 Nov 2026 22:02:47 +0000
Message-ID: <591416.c7069900429@nixpkgs.nixlore.dev>
In-Reply-To: <591416@nixpkgs.nixlore.dev>
References: <591416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591416#issuecomment-7069900429
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121220247.VBu4jw-YFQJE8hGUpLHrTV81e0FJSR1NpVSjQtAOIx0@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591416`
Commit: [`834eac2bd94d2fda9f8662a31595d433680be61f`](https://github.com/NixOS/nixpkgs/commit/834eac2bd94d2fda9f8662a31595d433680be61f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/834eac2bd94d2fda9f8662a31595d433680be61f..pull/591416/head))
Merge: [`8513d98b929539067889bcc23579adb1b3af3dc9`](https://github.com/NixOS/nixpkgs/commit/8513d98b929539067889bcc23579adb1b3af3dc9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44953398870/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/slxnkdxlw028szybpypdv9nig5b69hwc-jfrog-cli-2.133.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/armkv2hrdxjxp03wf4ykgixgxdjikav7-jfrog-cli-2.133.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6zk5522xlxymrjkd796hyg025f9gma94-jfrog-cli-2.133.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jfrog-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jfrog-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jfrog-cli
