From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] source-meta-json-schema: 16.12.0 -> 17.3.4
Date: Mon, 26 Oct 2026 21:38:31 +0000
Message-ID: <573881.c6427960308@nixpkgs.nixlore.dev>
In-Reply-To: <573881@nixpkgs.nixlore.dev>
References: <573881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573881#issuecomment-6427960308
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261026213831.mmEHBVttfxHhtrrsrDwzZBLl6OVX0s2rcS3jrvzGTOw@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 573881`
Commit: [`780658e976919dc172e1104dd1f6c89f1d8e1def`](https://github.com/NixOS/nixpkgs/commit/780658e976919dc172e1104dd1f6c89f1d8e1def) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/780658e976919dc172e1104dd1f6c89f1d8e1def..pull/573881/head))
Merge: [`4b76242f4375868bf81ed90ef620cf2bbb99a7b2`](https://github.com/NixOS/nixpkgs/commit/4b76242f4375868bf81ed90ef620cf2bbb99a7b2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40404647710/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wk7ls3ikpbnf317qichvq4n10h4kxssg-source-meta-json-schema-17.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4rvgmw85xjbp2fd2j9m80xzslbfmjcvp-source-meta-json-schema-17.3.0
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
