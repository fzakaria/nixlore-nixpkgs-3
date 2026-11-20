From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus-spawn: 0.3.12 -> 0.6.6
Date: Fri, 20 Nov 2026 22:41:54 +0000
Message-ID: <590472.c7052391620@nixpkgs.nixlore.dev>
In-Reply-To: <590472@nixpkgs.nixlore.dev>
References: <590472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590472#issuecomment-7052391620
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120224154.LEp5kLPPItGq7CuRAZz00kIvtL_2lmLZIcef6VO0jDg@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590472`
Commit: [`7e7f1d09b8dda2bf6a0ac8adeba7d8de3896f894`](https://github.com/NixOS/nixpkgs/commit/7e7f1d09b8dda2bf6a0ac8adeba7d8de3896f894) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7e7f1d09b8dda2bf6a0ac8adeba7d8de3896f894..pull/590472/head))
Merge: [`1364d11dd89089b7a2e3a3ec2ac5d2d43b3a9c0b`](https://github.com/NixOS/nixpkgs/commit/1364d11dd89089b7a2e3a3ec2ac5d2d43b3a9c0b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44830000741/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l5apphq9nfla1p3h3xngzmcsawys6lcs-incus-spawn-0.5.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s5mvmparpx90asbinsl18cs5b2g2r8p4-incus-spawn-0.5.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zknc845gjixlygd75m9p1c70pxwjqln4-incus-spawn-0.5.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- incus-spawn

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- incus-spawn

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- incus-spawn
