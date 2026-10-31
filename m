From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edencommon: 2026.07.27.00 -> 2026.12.14.00
Date: Sat, 31 Oct 2026 15:39:05 +0000
Message-ID: <365932.c6545515317@nixpkgs.nixlore.dev>
In-Reply-To: <365932@nixpkgs.nixlore.dev>
References: <365932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365932#issuecomment-6545515317
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031153905.4wVpweCivA5YZbRhATvkhSij-gyfZljnfJs4n2watDU@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 365932`
Commit: [`8e2b43a791fd51c7d4bd7b5b7a5831c072c30783`](https://github.com/NixOS/nixpkgs/commit/8e2b43a791fd51c7d4bd7b5b7a5831c072c30783) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8e2b43a791fd51c7d4bd7b5b7a5831c072c30783..pull/365932/head))
Merge: [`370f8923e75e2f7f5cc4550b9b5346e07b25cedb`](https://github.com/NixOS/nixpkgs/commit/370f8923e75e2f7f5cc4550b9b5346e07b25cedb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41214460258/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hm402qw40fbiv2k5ds5r1rsgb37iyjpw-watchman-2026.07.27.00 \
  /nix/store/nycdsbmfjd75l0j0f3x990yi38d9fw82-python3.13-pywatchman-3.0.0-dist \
  /nix/store/dsfl1g2qb6p4wsspqx8ri43bhf5hi0mp-rs-git-fsmonitor-0.2.0 \
  /nix/store/05zlnkjdk070na41fnv0wb59wf7j3yp6-edencommon-2026.08.10.00-dev \
  /nix/store/jm9387n98nakq8wqf0sqmwlcl2by8j8n-python3.13-pywatchman-3.0.0 \
  /nix/store/lla43aqpgy3n98zbbmgzk55g90m36mg2-python3.14-pywatchman-3.0.0 \
  /nix/store/jwamk5vjb9s9c43648zmixr5ip0injlx-edencommon-2026.08.10.00 \
  /nix/store/sm1x2f2c7x3m5nni05rfgrfdl68kkbaf-python3.14-pywatchman-3.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/39gzkjy3ql08v5fiyq9hh33h78gjkhma-python3.13-pywatchman-3.0.0 \
  /nix/store/j9fsmg4f0fhjk6c14q3kvbwjfaa2y1lb-rs-git-fsmonitor-0.2.0 \
  /nix/store/x4araswn3ybk9bm60i3klq0gsnyv0frc-python3.13-pywatchman-3.0.0-dist \
  /nix/store/662vaj9jn7gjrlicl6p4cf0p4k1pqrwi-edencommon-2026.08.10.00 \
  /nix/store/5p8ll7c0ab4hvcxdsclpfw4najbkny38-python3.14-pywatchman-3.0.0-dist \
  /nix/store/3rag6kznjlp0xfsqva0x1p65f76pdq49-python3.14-pywatchman-3.0.0 \
  /nix/store/xm4cjs46jnx5c2q36s5rcfdji005zdlq-edencommon-2026.08.10.00-dev \
  /nix/store/17brffj20pxb4x7gnypw925x9lqah2ss-watchman-2026.07.27.00
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kf675qy1mjl2sxyjw1322g6zw33pv52n-edencommon-2026.08.10.00-dev \
  /nix/store/8x5bmglck7y214153a0ihsvanl5c8ymk-python3.13-pywatchman-3.0.0 \
  /nix/store/di2s6lj083z8qazarmflf3l8r720m19r-rs-git-fsmonitor-0.2.0 \
  /nix/store/j73gd0b2b7mq0css4db06plpjimc4hl7-python3.14-pywatchman-3.0.0-dist \
  /nix/store/z5prk3a27ja0pzm42pn14k3limm1lph4-edencommon-2026.08.10.00 \
  /nix/store/pmwkfy3hs3zcd6x5py60zg8f6c38df29-python3.14-pywatchman-3.0.0 \
  /nix/store/da71yjavhwhjyf6k6wziqfgg74ldh161-watchman-2026.07.27.00 \
  /nix/store/ldpl0sxjy6iz8pb8zy4a76ssnr30zq4z-python3.13-pywatchman-3.0.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- edencommon
- rs-git-fsmonitor
- watchman
- python314Packages.pywatchman
- python313Packages.pywatchman

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- edencommon
- rs-git-fsmonitor
- watchman
- python314Packages.pywatchman
- python313Packages.pywatchman

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- edencommon
- python313Packages.pywatchman
- python314Packages.pywatchman
- rs-git-fsmonitor
- watchman
