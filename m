From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] source-meta-json-schema: 16.12.0 -> 17.3.4
Date: Tue, 20 Oct 2026 10:22:18 +0000
Message-ID: <573881.c6288754858@nixpkgs.nixlore.dev>
In-Reply-To: <573881@nixpkgs.nixlore.dev>
References: <573881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573881#issuecomment-6288754858
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261020102218.YBuI_8gDNQfPSmdz2F8e6NQZuLEojvwbMHXahwSe6iI@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573881`
Commit: [`1229d053031a2e0d42407fc30b4c98b74898f977`](https://github.com/NixOS/nixpkgs/commit/1229d053031a2e0d42407fc30b4c98b74898f977) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1229d053031a2e0d42407fc30b4c98b74898f977..pull/573881/head))
Merge: [`201f4c613a744f0562ca2553435e038221783989`](https://github.com/NixOS/nixpkgs/commit/201f4c613a744f0562ca2553435e038221783989)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39405950748/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cbc783pd6an2a40fps4q70d9vv3192r1-source-meta-json-schema-17.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v13r6a8q4wjfhli117srqghb0hsv5j3g-source-meta-json-schema-17.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- source-meta-json-schema

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- source-meta-json-schema

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- source-meta-json-schema
