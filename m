From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bend2: 2.0.37 -> 2.0.41
Date: Fri, 30 Oct 2026 10:35:23 +0000
Message-ID: <579271.c6520629581@nixpkgs.nixlore.dev>
In-Reply-To: <579271@nixpkgs.nixlore.dev>
References: <579271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579271#issuecomment-6520629581
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030103523.8tnC8EZC4XJ12ATsVNT4Me0j2HZUvEwsjeiYMoaIhU0@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579271`
Commit: [`3323a0605ab16433a08252099798835be08d3028`](https://github.com/NixOS/nixpkgs/commit/3323a0605ab16433a08252099798835be08d3028) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3323a0605ab16433a08252099798835be08d3028..pull/579271/head))
Merge: [`c8b5afddb5bac2ac43f65e270857ea3b0a42b84f`](https://github.com/NixOS/nixpkgs/commit/c8b5afddb5bac2ac43f65e270857ea3b0a42b84f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41040293989/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/imbajc5mypmyyr060q7njlmw7gdcvlvj-bend2-2.0.39
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q9911f6n4v5c8vkq8sk908dgbpgv3c6z-bend2-2.0.39
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bend2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bend2

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- bend2
