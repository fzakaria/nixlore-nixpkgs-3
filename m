From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitbeaker-cli: 44.1.10 -> 44.2.1
Date: Sun, 27 Dec 2026 22:13:02 +0000
Message-ID: <607934.c8131756714@nixpkgs.nixlore.dev>
In-Reply-To: <607934@nixpkgs.nixlore.dev>
References: <607934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607934#issuecomment-8131756714
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 607934 --tests`
Commit: [`e2275fbd813e354f8dae6636baa328e97e92538e`](https://github.com/NixOS/nixpkgs/commit/e2275fbd813e354f8dae6636baa328e97e92538e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e2275fbd813e354f8dae6636baa328e97e92538e..pull/607934/head))
Merge: [`392d69355fc5e23a67216fb31b3c98d2309c9769`](https://github.com/NixOS/nixpkgs/commit/392d69355fc5e23a67216fb31b3c98d2309c9769)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/52137378411/attempts/10

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/2z603qadzvzfiwhjz02qrcsrhiyi96ja-gitbeaker-cli-44.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/8kkvginq05vz652v5xzsq4a42msa0ksb-gitbeaker-cli-44.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/837p1c2lnyx32wjjvpcf5jfn44xn7b8f-gitbeaker-cli-44.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitbeaker-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gitbeaker-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gitbeaker-cli
