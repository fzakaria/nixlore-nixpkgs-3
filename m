From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad-testing-small: 10.0-2026-11-20 -> 10.0-2026-12-15
Date: Thu, 26 Nov 2026 03:07:12 +0000
Message-ID: <592833.c7181412192@nixpkgs.nixlore.dev>
In-Reply-To: <592833@nixpkgs.nixlore.dev>
References: <592833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592833#issuecomment-7181412192
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126030712.GDD7HaQHrN-FFmFBX-_lFh5m9W654ZwV-ZDZHHbhdjo@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592833`
Commit: [`a1b11acc48d49895d29df6d6cfdbffb3a532d0c3`](https://github.com/NixOS/nixpkgs/commit/a1b11acc48d49895d29df6d6cfdbffb3a532d0c3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a1b11acc48d49895d29df6d6cfdbffb3a532d0c3..pull/592833/head))
Merge: [`b31a8e7c2169a6da4630129ff089f8c7fc509ce4`](https://github.com/NixOS/nixpkgs/commit/b31a8e7c2169a6da4630129ff089f8c7fc509ce4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45737677407/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qnah8v3ny3lj69i8s0wmkki7r8pb47y8-kicad-testing-10.0-2026-11-21 \
  /nix/store/55kkz65ami3m9lmpzlwk1cpj6py9hy5i-kicad-testing-small-10.0-2026-11-21
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/58j04gzpzfbvcpl0giyswkmh0d8y6qdh-kicad-testing-small-10.0-2026-11-21 \
  /nix/store/7rq1xjria25y42j571jf5mc7xgnjrqs4-kicad-testing-10.0-2026-11-21
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- kicad-testing-small
- kicad-testing

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- kicad-testing-small
- kicad-testing
