From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] storj-uplink: 1.153.2 -> 1.168.0
Date: Fri, 06 Nov 2026 07:17:51 +0000
Message-ID: <565589.c6679476857@nixpkgs.nixlore.dev>
In-Reply-To: <565589@nixpkgs.nixlore.dev>
References: <565589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565589#issuecomment-6679476857
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261106071751.IfpXZ7WbUHt7M2mAexMnbpp3Rg2OBdGJSWnXj0ATRiQ@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 565589`
Commit: [`d24a7a1b2d90e92798260d5ddee2295155a21fc3`](https://github.com/NixOS/nixpkgs/commit/d24a7a1b2d90e92798260d5ddee2295155a21fc3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d24a7a1b2d90e92798260d5ddee2295155a21fc3..pull/565589/head))
Merge: [`be36948412bc9a662d991344b0fca6013af1eeb5`](https://github.com/NixOS/nixpkgs/commit/be36948412bc9a662d991344b0fca6013af1eeb5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42174210999/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0cz5g572prinhz1dic1js6lf26q6zgjk-storj-uplink-1.166.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/008msxh4ia5b053rfsixzj5r4mld81lb-storj-uplink-1.166.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jh40gz4dbwjz0bzfvzbangh6rn0icbib-storj-uplink-1.166.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- storj-uplink

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- storj-uplink

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- storj-uplink
