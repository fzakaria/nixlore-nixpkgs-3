From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-risczero: 3.0.6 -> 3.2.0
Date: Sat, 21 Nov 2026 21:56:33 +0000
Message-ID: <591441.c7069827765@nixpkgs.nixlore.dev>
In-Reply-To: <591441@nixpkgs.nixlore.dev>
References: <591441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591441#issuecomment-7069827765
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121215633.7s8V1tFEHhZh1HI7ViCY5F5-QquXPf3go78RQrexoA0@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591441`
Commit: [`e46426f27cc1d2a431bfe697e2e91a28c5248fea`](https://github.com/NixOS/nixpkgs/commit/e46426f27cc1d2a431bfe697e2e91a28c5248fea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e46426f27cc1d2a431bfe697e2e91a28c5248fea..pull/591441/head))
Merge: [`da3cd6d642c78e9643db1c961b278063e516f380`](https://github.com/NixOS/nixpkgs/commit/da3cd6d642c78e9643db1c961b278063e516f380)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44952719775/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sv2p4sxkj26kx15pa9xv9is26v36231l-cargo-risczero-3.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cbsqxrvd3i20cwsfxp6cbisvggd53vcs-cargo-risczero-3.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-risczero

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-risczero
