From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whitebophir: 1.19.1 -> 2.18.64
Date: Mon, 19 Oct 2026 23:34:33 +0000
Message-ID: <575352.c6279699772@nixpkgs.nixlore.dev>
In-Reply-To: <575352@nixpkgs.nixlore.dev>
References: <575352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575352#issuecomment-6279699772
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261019233433._1i_Q6I_-4AjomfcLmvmEO1VM8P0-ZDlCZ3VtPR_ZmQ@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575352`
Commit: [`2d6805cb677e7153b67cb076fffb2edc33ef739c`](https://github.com/NixOS/nixpkgs/commit/2d6805cb677e7153b67cb076fffb2edc33ef739c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d6805cb677e7153b67cb076fffb2edc33ef739c..pull/575352/head))
Merge: [`a7ebaef79269b11bc9af4aaf544906f31de0696c`](https://github.com/NixOS/nixpkgs/commit/a7ebaef79269b11bc9af4aaf544906f31de0696c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39341367618/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dnqdadpijn9fly2an6madvii4z90qdi9-whitebophir-2.18.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vh18d5a8y5zz4j26n09nzmx16v6irlnv-whitebophir-2.18.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7q52g3vcd9cikpsvqivqamyvpd86d7kh-whitebophir-2.18.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- whitebophir

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- whitebophir

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- whitebophir
