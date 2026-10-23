From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.appthreat-vulnerability-db: 6.7.8 -> 7.0.11
Date: Fri, 23 Oct 2026 05:43:01 +0000
Message-ID: <556786.c6358310263@nixpkgs.nixlore.dev>
In-Reply-To: <556786@nixpkgs.nixlore.dev>
References: <556786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556786#issuecomment-6358310263
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023054301.EFQJ7PUpJYVNPS9UCmn4ORpHtzLmOY7q13K-bMYd3Yk@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 556786`
Commit: [`8451d91c98b54775b8ebce13aa3eb9ff487cf78c`](https://github.com/NixOS/nixpkgs/commit/8451d91c98b54775b8ebce13aa3eb9ff487cf78c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8451d91c98b54775b8ebce13aa3eb9ff487cf78c..pull/556786/head))
Merge: [`43ce5b1efb4214bcd6ee5115a59297036acbf311`](https://github.com/NixOS/nixpkgs/commit/43ce5b1efb4214bcd6ee5115a59297036acbf311)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39906828676/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jdzsvvgs5qxq9prc35brkfd7f876d3wn-python3.14-appthreat-vulnerability-db-7.0.2-dist \
  /nix/store/7qzw62rr07qb6mc2mypdlcpjlws06vdj-python3.13-appthreat-vulnerability-db-7.0.2-dist \
  /nix/store/m242mp09nq0xb5y1asq87vvjaacyjj5l-python3.13-appthreat-vulnerability-db-7.0.2 \
  /nix/store/kqnmd1gcjiv49i3yp777sbza963ncvb3-python3.14-appthreat-vulnerability-db-7.0.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s1dqmlrrdh0dkv86phrckidlik8zqb6b-python3.13-appthreat-vulnerability-db-7.0.2 \
  /nix/store/sq306brvq1pjpsqlchwxhy18ywxzcpx7-python3.14-appthreat-vulnerability-db-7.0.2-dist \
  /nix/store/cm2053z0ky7lghyfv698qb52c2f0sqk8-python3.14-appthreat-vulnerability-db-7.0.2 \
  /nix/store/2p6iiaz1xr8jyy3k7wdk9l5s23rn5h8k-python3.13-appthreat-vulnerability-db-7.0.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cia3paj79l5g8mcd72irqx3hd8h1fcwa-python3.13-appthreat-vulnerability-db-7.0.2-dist \
  /nix/store/d9iwc1asdp47d3f1lbvym6ka790dzzla-python3.14-appthreat-vulnerability-db-7.0.2-dist \
  /nix/store/vxj5fhga83722gwbrb8hjhqs54kf5iz9-python3.13-appthreat-vulnerability-db-7.0.2 \
  /nix/store/ffwii83gyjhyxh9yd2dpvykcscil4c6r-python3.14-appthreat-vulnerability-db-7.0.2
```
---
### `x86_64-linux`

  :x: 5 packages failed to build:

- dep-scan
- python313Packages.ds-analysis-lib
- python313Packages.ds-server-lib
- python314Packages.ds-server-lib
- python314Packages.ds-analysis-lib

  :white_check_mark: 2 packages built:

- python313Packages.appthreat-vulnerability-db
- python314Packages.appthreat-vulnerability-db

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- python313Packages.ds-analysis-lib
- python313Packages.ds-server-lib
- python314Packages.ds-server-lib
- python314Packages.ds-analysis-lib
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
