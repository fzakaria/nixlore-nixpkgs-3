From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdq: 0.10.0 -> 0.11.0
Date: Fri, 01 Jan 2027 15:28:51 +0000
Message-ID: <609930.c8284352983@nixpkgs.nixlore.dev>
In-Reply-To: <609930@nixpkgs.nixlore.dev>
References: <609930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609930#issuecomment-8284352983
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 609930`
Commit: [`600beeca7e23e5bdc04bbbb5ab16cc6b20907619`](https://github.com/NixOS/nixpkgs/commit/600beeca7e23e5bdc04bbbb5ab16cc6b20907619) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/600beeca7e23e5bdc04bbbb5ab16cc6b20907619..pull/609930/head))
Merge: [`adb53d30063f69f0bda616e9cf6cf25559d11de9`](https://github.com/NixOS/nixpkgs/commit/adb53d30063f69f0bda616e9cf6cf25559d11de9)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/53148968263/attempts/3

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/r675brli6gs86vkqrkpilaf4j82acgn8-mdq-0.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/b2bczdc2wfg9clbx0dzq3xl4l7bnfh5g-mdq-0.11.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/3wxg3d9dm6xa9hfhyqgw8b8924pqnnnb-mdq-0.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mdq

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mdq

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mdq
