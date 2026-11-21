From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgfmt: 2.3.2 -> 2.3.7
Date: Sat, 21 Nov 2026 23:44:05 +0000
Message-ID: <591089.c7071069208@nixpkgs.nixlore.dev>
In-Reply-To: <591089@nixpkgs.nixlore.dev>
References: <591089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591089#issuecomment-7071069208
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121234405.TQDFJ2wf2WMDcvshoiRnaKbCosmlM3d6fmTJ3wtoc2Y@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591089`
Commit: [`ed5a1beb39f7cbe7ff1ecf8e20b0c202b0223c47`](https://github.com/NixOS/nixpkgs/commit/ed5a1beb39f7cbe7ff1ecf8e20b0c202b0223c47) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ed5a1beb39f7cbe7ff1ecf8e20b0c202b0223c47..pull/591089/head))
Merge: [`9420e76f3c5b1b6ea13ee785f811696965a0170f`](https://github.com/NixOS/nixpkgs/commit/9420e76f3c5b1b6ea13ee785f811696965a0170f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44962479185/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dwnjyi27iy0qvhwx07i934y055rbb8vc-pgfmt-2.3.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/22sc70i0p75dgmlc64pdsmnamz1xvirw-pgfmt-2.3.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1pbhq6x81ickfgsh1780dfgybnrcklhn-pgfmt-2.3.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pgfmt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pgfmt

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pgfmt
