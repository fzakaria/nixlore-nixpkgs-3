From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osv-scanner: 2.7.0 -> 2.8.1
Date: Sat, 21 Nov 2026 23:16:37 +0000
Message-ID: <591178.c7070765027@nixpkgs.nixlore.dev>
In-Reply-To: <591178@nixpkgs.nixlore.dev>
References: <591178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591178#issuecomment-7070765027
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121231637.heexpjrMVDVH69UsLSGPNW0NXv3xq1lqMnjbIPBRtM4@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591178`
Commit: [`635a7c0024dce2b97887c208f11525d198ae56e1`](https://github.com/NixOS/nixpkgs/commit/635a7c0024dce2b97887c208f11525d198ae56e1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/635a7c0024dce2b97887c208f11525d198ae56e1..pull/591178/head))
Merge: [`5d12f04673541d47edead3d7e6e6aad1cf006b67`](https://github.com/NixOS/nixpkgs/commit/5d12f04673541d47edead3d7e6e6aad1cf006b67)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44959171078/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6d7z5yjmqv6a127n7wb1c7j7mz47j088-osv-scanner-2.7.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2i37sqrvw4zg66pf3g72zigvvhf85p8a-osv-scanner-2.7.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2dihmfsd2x794kr7rxpy34cqwhw1ihp5-osv-scanner-2.7.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- osv-scanner

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- osv-scanner

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- osv-scanner
