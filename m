From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] txr: 302 -> 305
Date: Sun, 22 Nov 2026 09:29:07 +0000
Message-ID: <591536.c7077178018@nixpkgs.nixlore.dev>
In-Reply-To: <591536@nixpkgs.nixlore.dev>
References: <591536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591536#issuecomment-7077178018
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261122092907.EcmjZCQCnPltjEqZk46h4NpqXgys0zimzHm-RWGC2_g@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591536`
Commit: [`cffb726b1a1055218611b39d1976845c5f912510`](https://github.com/NixOS/nixpkgs/commit/cffb726b1a1055218611b39d1976845c5f912510) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cffb726b1a1055218611b39d1976845c5f912510..pull/591536/head))
Merge: [`ca6867e91dc8acedb68f04098249d3c10e9343cc`](https://github.com/NixOS/nixpkgs/commit/ca6867e91dc8acedb68f04098249d3c10e9343cc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45006682274/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2162k0dd8fihg5g00rgjb97b5lgq5mwf-txr-303
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ccws3v13y6cjfsycv7shbq0hls8dw5jn-txr-303
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- txr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- txr

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- txr
