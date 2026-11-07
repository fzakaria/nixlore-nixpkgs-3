From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightwalletd: 0.4.19 -> 0.7.0
Date: Sat, 07 Nov 2026 11:59:06 +0000
Message-ID: <546050.c6706650827@nixpkgs.nixlore.dev>
In-Reply-To: <546050@nixpkgs.nixlore.dev>
References: <546050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546050#issuecomment-6706650827
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261107115906.jxUaqLulTTywXLDRm_u6tCtUzQFRuIVexbK5nHR6Klk@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 546050`
Commit: [`d1ec3b88d43d7274619d75408ef71fda9c074d61`](https://github.com/NixOS/nixpkgs/commit/d1ec3b88d43d7274619d75408ef71fda9c074d61) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d1ec3b88d43d7274619d75408ef71fda9c074d61..pull/546050/head))
Merge: [`c19968c0e297bd21356c29b6f66ce5f4b6f06f0d`](https://github.com/NixOS/nixpkgs/commit/c19968c0e297bd21356c29b6f66ce5f4b6f06f0d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42368831358/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pmw98n19q88rx7xj2vbr094qizypnbxk-lightwalletd-0.6.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3iq9xj43kydx1nr9ygkx6rb56i75wx6a-lightwalletd-0.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lightwalletd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lightwalletd

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- lightwalletd
