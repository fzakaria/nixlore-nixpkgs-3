From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saldo: 0.8.4 -> 0.9.3
Date: Sat, 14 Nov 2026 09:05:30 +0000
Message-ID: <587597.c6874952482@nixpkgs.nixlore.dev>
In-Reply-To: <587597@nixpkgs.nixlore.dev>
References: <587597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587597#issuecomment-6874952482
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114090530.gRDnKngnHgl0kehtRzIX8m6_1PWDhuIraMMx3lORiWU@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587597`
Commit: [`ab1652c12ad8bc07494f6d4d8431d5bb3a65f3ab`](https://github.com/NixOS/nixpkgs/commit/ab1652c12ad8bc07494f6d4d8431d5bb3a65f3ab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ab1652c12ad8bc07494f6d4d8431d5bb3a65f3ab..pull/587597/head))
Merge: [`a6218892bba3dd85fa1d6c2d54b621174d5740ec`](https://github.com/NixOS/nixpkgs/commit/a6218892bba3dd85fa1d6c2d54b621174d5740ec)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43578538500/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3i22zrlna8cxblsfwx9fd0isn1v5ccp3-saldo-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fwbrfpqvi8fsji2yy5740riv5z00ir30-saldo-0.9.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dg1q0rzmxqin3h5a1yrgmc1ws39b65jy-saldo-0.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- saldo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- saldo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- saldo
