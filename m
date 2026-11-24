From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weasis: 4.8.0 -> 4.8.2
Date: Tue, 24 Nov 2026 21:34:31 +0000
Message-ID: <592516.c7145110207@nixpkgs.nixlore.dev>
In-Reply-To: <592516@nixpkgs.nixlore.dev>
References: <592516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592516#issuecomment-7145110207
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124213431.WI7dJ1gplyzHXn9Y4OWXdUls6rgwyTRjiIFVIXNCVyw@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592516`
Commit: [`d43400f5543dc9145a2608ea9764e63d3aa01bb2`](https://github.com/NixOS/nixpkgs/commit/d43400f5543dc9145a2608ea9764e63d3aa01bb2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d43400f5543dc9145a2608ea9764e63d3aa01bb2..pull/592516/head))
Merge: [`49f68713d80bf727931e232000eaa3feb6df458c`](https://github.com/NixOS/nixpkgs/commit/49f68713d80bf727931e232000eaa3feb6df458c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45490264796/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k12i5c144i506xy9f7p18kyh39nmsh35-weasis-4.8.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/av8wmmhygigac58czlsccj30m5bsgyim-weasis-4.8.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/326g2w3sm3lrmmi0k4dadjzdwgqw0qz6-weasis-4.8.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- weasis

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- weasis

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- weasis
