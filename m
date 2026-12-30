From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n8n: 2.39.6 -> 2.50.20
Date: Wed, 30 Dec 2026 14:51:42 +0000
Message-ID: <607452.c8224686246@nixpkgs.nixlore.dev>
In-Reply-To: <607452@nixpkgs.nixlore.dev>
References: <607452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607452#issuecomment-8224686246
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 607452 --tests`
Commit: [`0bba452ab98630a5990f1f530061bd3bd4ba9cb8`](https://github.com/NixOS/nixpkgs/commit/0bba452ab98630a5990f1f530061bd3bd4ba9cb8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0bba452ab98630a5990f1f530061bd3bd4ba9cb8..pull/607452/head))
Merge: [`b17087ebd9b2b1ad5367ee8837bd444d34cc0052`](https://github.com/NixOS/nixpkgs/commit/b17087ebd9b2b1ad5367ee8837bd444d34cc0052)

Triggered by @gepbird (29818440)
Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/52763716747/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/z4dcinvd2dky1jz0axafagkyd174wv3v-n8n-2.50.20 \
  /nix/store/90sxk2bd48qkbi4dnjvhw1466617d3d2-vm-test-run-n8n
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/bhq6yrizrim42vdjx9xflqkyppjp0vm7-n8n-2.50.20
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/f1iq2rz5vh6a2dk8ipkpb0wx9vi6db2k-n8n-2.50.20
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- n8n.tests
:white_check_mark: 1 package built:

- n8n

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- n8n
:grey_question: 1 package not supported on this runner:

- n8n.tests

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- n8n
:grey_question: 1 package not supported on this runner:

- n8n.tests
