From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyclonedds: 11.1.0 -> 11.1.1
Date: Wed, 11 Nov 2026 13:22:49 +0000
Message-ID: <585545.c6796987279@nixpkgs.nixlore.dev>
In-Reply-To: <585545@nixpkgs.nixlore.dev>
References: <585545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585545#issuecomment-6796987279
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261111132249.Cus1lbz9EkThoxLxurZbcC4E9e0ABFOEzANJ9NUDojc@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585545`
Commit: [`26d6590fa0321cf66aaf2760d5ab07f54f97e12c`](https://github.com/NixOS/nixpkgs/commit/26d6590fa0321cf66aaf2760d5ab07f54f97e12c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/26d6590fa0321cf66aaf2760d5ab07f54f97e12c..pull/585545/head))
Merge: [`51515b26e6b272bab34e9ce56d8159febaa8ef37`](https://github.com/NixOS/nixpkgs/commit/51515b26e6b272bab34e9ce56d8159febaa8ef37)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43026736736/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1sa6irmlcr2kkmh2ylcqxh35fvagvi0g-cyclonedds-cxx-11.0.1-dev \
  /nix/store/hi4zp7x17hpk9z5i1y157lbh04z6d2qh-cyclonedds-cxx-11.0.1 \
  /nix/store/pzlsjz006gnxzkr4qlaqpyy6m2ahg70x-cyclonedds-11.1.0 \
  /nix/store/q921rjr5kb5s7cr121m63nqgzxpjd3l9-nanomq-0.25.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v1i7sd6cbq4dd26l27n97cr3bj5bp6qq-cyclonedds-cxx-11.0.1-dev \
  /nix/store/x81fkd0bsbqigb0m3ql48ynhicwwmncd-cyclonedds-cxx-11.0.1 \
  /nix/store/zag9rl69ykivfr8zxqn0274cqgbv58rb-nanomq-0.25.7 \
  /nix/store/kkmc6g1nbq0jlrw08xjlnlyby7jgx157-cyclonedds-11.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4almcyzhg1i398k98pg8hrcildvrgfrd-cyclonedds-cxx-11.0.1 \
  /nix/store/vdm063mh8cj709g90db4lmsda37q3clf-cyclonedds-11.1.0 \
  /nix/store/m2vr070p02ahjki17hqlsn8pnr7p6i7n-cyclonedds-cxx-11.0.1-dev \
  /nix/store/pjhw88lijphxn466s3n38f5hbq1mac6a-nanomq-0.25.7
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- python313Packages.cyclonedds-python

  :white_check_mark: 3 packages built:

- cyclonedds
- cyclonedds-cxx
- nanomq

---
### `aarch64-linux`

  :x: 1 package failed to build:

- python313Packages.cyclonedds-python

  :white_check_mark: 3 packages built:

- cyclonedds
- cyclonedds-cxx
- nanomq

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- python313Packages.cyclonedds-python

  :white_check_mark: 3 packages built:

- cyclonedds
- cyclonedds-cxx
- nanomq
