From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] source-meta-json-schema: 16.12.0 -> 17.3.4
Date: Sat, 07 Nov 2026 10:53:06 +0000
Message-ID: <573881.c6705867769@nixpkgs.nixlore.dev>
In-Reply-To: <573881@nixpkgs.nixlore.dev>
References: <573881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573881#issuecomment-6705867769
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261107105306.ptD5wqz9pfayhE6Q85_ZZOZFWku5PvTdhsYRI1USzQA@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 573881`
Commit: [`4a04efd6d399b2d0dec51254157d22acb8d1e661`](https://github.com/NixOS/nixpkgs/commit/4a04efd6d399b2d0dec51254157d22acb8d1e661) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4a04efd6d399b2d0dec51254157d22acb8d1e661..pull/573881/head))
Merge: [`4d803899e7736e13a399d67150ffa5cde363cd38`](https://github.com/NixOS/nixpkgs/commit/4d803899e7736e13a399d67150ffa5cde363cd38)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42365012727/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vmcpzayz1dvplqwr39vzz3ybihy9g60f-source-meta-json-schema-17.3.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4bm9sw2xdvx0ixjyljmlm9q44cjjh3in-source-meta-json-schema-17.3.2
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
