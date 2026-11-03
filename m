From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.glean-parser: 20.2.0 -> 23.0.2
Date: Tue, 03 Nov 2026 08:01:00 +0000
Message-ID: <581872.c6598443896@nixpkgs.nixlore.dev>
In-Reply-To: <581872@nixpkgs.nixlore.dev>
References: <581872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581872#issuecomment-6598443896
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261103080100.5NqcdIDXBHNdMAJMPICBBzviqJpLHsVf8bYoMz7jlTo@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581872`
Commit: [`35bd3ec3b2dfa9dbd7bbd81e2e53ddab5a9e8f59`](https://github.com/NixOS/nixpkgs/commit/35bd3ec3b2dfa9dbd7bbd81e2e53ddab5a9e8f59) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/35bd3ec3b2dfa9dbd7bbd81e2e53ddab5a9e8f59..pull/581872/head))
Merge: [`cfde8c1a2393f7c0e4c4980513471e90582cc6fe`](https://github.com/NixOS/nixpkgs/commit/cfde8c1a2393f7c0e4c4980513471e90582cc6fe)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41597668833/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/824z4kl5ic2vq9c3nz4v606sxnficg4y-python3.14-glean-parser-22.0.1 \
  /nix/store/vm6lgq1bl8ds6avdb7x06s0sk2002kcs-python3.14-glean-parser-22.0.1-dist \
  /nix/store/c80r5grd63wz7q4a8rgyrykblmrgy182-mozillavpn-2.40.0 \
  /nix/store/mhh99yhknv4ncr5v0b5p9av079z0crx1-python3.13-glean-parser-22.0.1 \
  /nix/store/kk2r7y1cdapk7rdmgzzl3mfi9f6qi7nr-python3.13-glean-parser-22.0.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rjrwaklxg8njl53r37z74p1195cp4phn-python3.14-glean-parser-22.0.1-dist \
  /nix/store/l52j97jhzkl1vpblildvrkz1mgl9lwvz-python3.13-glean-parser-22.0.1 \
  /nix/store/2j1zkb01jcbf22557yprmq40pn4lsjzj-python3.13-glean-parser-22.0.1-dist \
  /nix/store/28gk7plbl3xc5rbh9mx7hja7mvglhv73-mozillavpn-2.40.0 \
  /nix/store/gzc92b4zqblpd5jdckg6z04lrqx22cqf-python3.14-glean-parser-22.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y0j3mxbjm4f02khbxfjmwgxm667mmzz3-python3.13-glean-parser-22.0.1 \
  /nix/store/bmpdpijnir8xra3jm0s85bjq210mc16p-python3.14-glean-parser-22.0.1-dist \
  /nix/store/xxcsdplj8qrqa9x08ilq5x761xcy6g6s-python3.14-glean-parser-22.0.1 \
  /nix/store/i4c9g18x51v1ihxwp5wkq7jgmywlpc0g-python3.13-glean-parser-22.0.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.glean-parser
- python314Packages.glean-parser
- mozillavpn

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.glean-parser
- python313Packages.glean-parser
- mozillavpn

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.glean-parser
- python314Packages.glean-parser
