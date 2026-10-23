From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] credhub-cli: 2.9.60 -> 2.9.65
Date: Fri, 23 Oct 2026 01:29:27 +0000
Message-ID: <560061.c6355191659@nixpkgs.nixlore.dev>
In-Reply-To: <560061@nixpkgs.nixlore.dev>
References: <560061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560061#issuecomment-6355191659
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023012927.vEOuafpOcp9q5QvpASsPlrlnwG1pSEKxq7Dt9-iPQL4@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 560061`
Commit: [`7e40f4487493d7108003b422f9308071d81317b1`](https://github.com/NixOS/nixpkgs/commit/7e40f4487493d7108003b422f9308071d81317b1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7e40f4487493d7108003b422f9308071d81317b1..pull/560061/head))
Merge: [`6acaf4e4bb248fde5c0644db21075b3bb52bbcf0`](https://github.com/NixOS/nixpkgs/commit/6acaf4e4bb248fde5c0644db21075b3bb52bbcf0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39883874335/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ninr2zvb1p4famyjj3wcim0mqknp5wn9-credhub-cli-2.9.62
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y2zw3gca4bv5higfvk7abi76anpqb1r6-credhub-cli-2.9.62
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vkhdajngc57acc8p90gi2r5sgpbbig8d-credhub-cli-2.9.62
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- credhub-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- credhub-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- credhub-cli
