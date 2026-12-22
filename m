From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yarn-zpm: 6.0.0-rc.24 -> 6.0.0-rc.25, add fetch test
Date: Tue, 22 Dec 2026 08:32:10 +0000
Message-ID: <605899.c7943455718@nixpkgs.nixlore.dev>
In-Reply-To: <605899@nixpkgs.nixlore.dev>
References: <605899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605899#issuecomment-7943455718
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 605899 --tests`
Commit: [`585c66a0aaae66f4869f16199b83004d1d54d642`](https://github.com/NixOS/nixpkgs/commit/585c66a0aaae66f4869f16199b83004d1d54d642) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/585c66a0aaae66f4869f16199b83004d1d54d642..pull/605899/head))
Merge: [`da5ecf6edf1b488915524929397fa7d051c10848`](https://github.com/NixOS/nixpkgs/commit/da5ecf6edf1b488915524929397fa7d051c10848)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/51006237315/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/srcgaz13l4fklgw2ns8lh7makx9rcrdl-yarn-zpm-6.0.0-rc.25
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/k9ww7flkxadfr1bq10brqvw39x5m3l3i-yarn-zpm-6.0.0-rc.25
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/gm747wp1n1pqa8h5f7whgn0dzm5g1vhn-yarn-zpm-fetch-test-salted-q8n5l0h6zshd \
  /nix/store/drd823xan18hbc9dsd5sldg1c0r7diph-resolvconf-shim-0 \
  /nix/store/yk2n0a7liav4rs4vliznwh0xzg71ijiw-yarn-zpm-6.0.0-rc.25
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- yarn-zpm.tests.fetch-test

  :white_check_mark: 1 package built:

- yarn-zpm

---
### `aarch64-linux`

  :x: 1 package failed to build:

- yarn-zpm.tests.fetch-test

  :white_check_mark: 1 package built:

- yarn-zpm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 test built:

- yarn-zpm.tests.fetch-test

  :white_check_mark: 2 packages built:

- darwin.resolvconf-shim
- yarn-zpm
