From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsc: 2.15.0 -> 2.16.0
Date: Tue, 24 Nov 2026 05:40:23 +0000
Message-ID: <592279.c7123166362@nixpkgs.nixlore.dev>
In-Reply-To: <592279@nixpkgs.nixlore.dev>
References: <592279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592279#issuecomment-7123166362
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124054023.DB2Tx_mj0LR0DabpGt83GmQJ0tLOrypEm32aIuMYCd8@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592279`
Commit: [`669eef174d6d80f5c48872abe80500e1a02a1004`](https://github.com/NixOS/nixpkgs/commit/669eef174d6d80f5c48872abe80500e1a02a1004) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/669eef174d6d80f5c48872abe80500e1a02a1004..pull/592279/head))
Merge: [`3aae5e0c5ab801b6b1e11a86777c4bb6521801e3`](https://github.com/NixOS/nixpkgs/commit/3aae5e0c5ab801b6b1e11a86777c4bb6521801e3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45334256309/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7hxxf4m23w5r5x1rh31bfvjy6kx22hj3-nsc-2.15.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ad4w0sl8k60gp5pyvywdkkmmyarrgs02-nsc-2.15.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gzc03slx9rkda9z5w7248girk7jwbdf1-nsc-2.15.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nsc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nsc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nsc
