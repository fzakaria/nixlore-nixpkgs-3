From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.appthreat-vulnerability-db: 6.7.8 -> 7.0.11
Date: Sat, 31 Oct 2026 06:09:04 +0000
Message-ID: <556786.c6539916115@nixpkgs.nixlore.dev>
In-Reply-To: <556786@nixpkgs.nixlore.dev>
References: <556786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556786#issuecomment-6539916115
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031060904.u8qO_mBGQ6bX3hnJGPBNNd27_rThNp7FiCxpMB6Glq4@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 556786`
Commit: [`d699317c60fbdaad2a0e93e90f3609048fb1e416`](https://github.com/NixOS/nixpkgs/commit/d699317c60fbdaad2a0e93e90f3609048fb1e416) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d699317c60fbdaad2a0e93e90f3609048fb1e416..pull/556786/head))
Merge: [`414cf67154b0b2594533fbef6da012e03d73cec3`](https://github.com/NixOS/nixpkgs/commit/414cf67154b0b2594533fbef6da012e03d73cec3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41174588646/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/psa8x2bvvabvfmc4l0a401ifzbacvr5z-python3.13-appthreat-vulnerability-db-7.0.3-dist \
  /nix/store/xfmblm6fw7lsfny6hfri75qhsdk4dn8p-python3.14-appthreat-vulnerability-db-7.0.3 \
  /nix/store/wdbdj9mbkdkzh11n21n0w5y84lg0k72x-python3.13-appthreat-vulnerability-db-7.0.3 \
  /nix/store/l08r1wkrh78daycjri03q1a5wmzrzahm-python3.14-appthreat-vulnerability-db-7.0.3-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hfm22i9m2373nr8w9x2qy8s3v1adsyjn-python3.13-appthreat-vulnerability-db-7.0.3-dist \
  /nix/store/3ahan9w2a07i82501nh64gg8mb6cxpi9-python3.14-appthreat-vulnerability-db-7.0.3-dist \
  /nix/store/4ix1ki6ck0fbhwzixyijm5xqhpyqyhcm-python3.14-appthreat-vulnerability-db-7.0.3 \
  /nix/store/q50pklhvi7sb2yvh8qm8pdxb61sgl2c7-python3.13-appthreat-vulnerability-db-7.0.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dkmjbn1i1bmfff46bi8fqnghm67x949j-python3.13-appthreat-vulnerability-db-7.0.3-dist \
  /nix/store/yhvna7ndg5d484hxlk1c7ybawm90s3gs-python3.14-appthreat-vulnerability-db-7.0.3-dist \
  /nix/store/2gdqxhdakbv5g6jnq3j1hvjm3f2a499x-python3.13-appthreat-vulnerability-db-7.0.3 \
  /nix/store/k2l3mj4dhyzcjchqp7crai2b0vdiirg7-python3.14-appthreat-vulnerability-db-7.0.3
```
---
### `x86_64-linux`

  :x: 5 packages failed to build:

- dep-scan
- python313Packages.ds-analysis-lib
- python314Packages.ds-analysis-lib
- python314Packages.ds-server-lib
- python313Packages.ds-server-lib

  :white_check_mark: 2 packages built:

- python313Packages.appthreat-vulnerability-db
- python314Packages.appthreat-vulnerability-db

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- python313Packages.ds-analysis-lib
- python313Packages.ds-server-lib
- python314Packages.ds-analysis-lib
- python314Packages.ds-server-lib
- dep-scan

  :white_check_mark: 2 packages built:

- python313Packages.appthreat-vulnerability-db
- python314Packages.appthreat-vulnerability-db

---
### `aarch64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- dep-scan
- python313Packages.ds-analysis-lib
- python313Packages.ds-server-lib
- python314Packages.ds-analysis-lib
- python314Packages.ds-server-lib

  :white_check_mark: 2 packages built:

- python313Packages.appthreat-vulnerability-db
- python314Packages.appthreat-vulnerability-db
