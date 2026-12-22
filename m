From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yarn-zpm: 6.0.0-rc.24 -> 6.0.0-rc.25, add fetch test
Date: Tue, 22 Dec 2026 12:26:45 +0000
Message-ID: <605899.c7950811710@nixpkgs.nixlore.dev>
In-Reply-To: <605899@nixpkgs.nixlore.dev>
References: <605899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605899#issuecomment-7950811710
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 605899 --tests`
Commit: [`35a31cfa0bd604c5f986eceaa03de0cf18270967`](https://github.com/NixOS/nixpkgs/commit/35a31cfa0bd604c5f986eceaa03de0cf18270967) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/35a31cfa0bd604c5f986eceaa03de0cf18270967..pull/605899/head))
Merge: [`2718a16ccb68eca40e01b969847d061d7d9aca36`](https://github.com/NixOS/nixpkgs/commit/2718a16ccb68eca40e01b969847d061d7d9aca36)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/51045320962/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/srcgaz13l4fklgw2ns8lh7makx9rcrdl-yarn-zpm-6.0.0-rc.25 \
  /nix/store/qxgkw6cvdpl0xizi5mnrhkl2fkbjhvmq-yarn-zpm-fetch-test-salted-vg01ym1d67j4 \
  /nix/store/m6sz774dv8gs0gdddyxxsmkxbaklq34m-yarn-zpm-no-node-test-salted-9cqcd5izgvxz
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/k9ww7flkxadfr1bq10brqvw39x5m3l3i-yarn-zpm-6.0.0-rc.25 \
  /nix/store/kk9lmbjraas64n7fhq75mbpdvk1gnif2-yarn-zpm-fetch-test-salted-b1dxfig6qgkd \
  /nix/store/c9x82hp9bp8x0nwvq0bfq8lwps28ikjv-yarn-zpm-no-node-test-salted-n5rrl1p1876m
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/kdhxwyz1r0rrb2l8z18qx7x3ysg7x6gn-yarn-zpm-fetch-test-salted-js3md5r19ifn \
  /nix/store/drd823xan18hbc9dsd5sldg1c0r7diph-resolvconf-shim-0 \
  /nix/store/72c853a9fcs396g4lx8hnasii7lspfix-yarn-zpm-no-node-test-salted-5spa2xblh3mk \
  /nix/store/yk2n0a7liav4rs4vliznwh0xzg71ijiw-yarn-zpm-6.0.0-rc.25
```
---
### `x86_64-linux`

  :white_check_mark: 2 tests built:

- yarn-zpm.tests.fetch-test
- yarn-zpm.tests.offline-test

  :white_check_mark: 1 package built:

- yarn-zpm

---
### `aarch64-linux`

  :white_check_mark: 2 tests built:

- yarn-zpm.tests.fetch-test
- yarn-zpm.tests.offline-test

  :white_check_mark: 1 package built:

- yarn-zpm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 tests built:

- yarn-zpm.tests.fetch-test
- yarn-zpm.tests.offline-test

  :white_check_mark: 2 packages built:

- darwin.resolvconf-shim
- yarn-zpm
