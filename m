From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: 7.18 -> 7.25
Date: Fri, 30 Oct 2026 20:05:16 +0000
Message-ID: <559396.c6532400443@nixpkgs.nixlore.dev>
In-Reply-To: <559396@nixpkgs.nixlore.dev>
References: <559396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559396#issuecomment-6532400443
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030200516.Ybvr8Zi-kIxl8L4rh_69Qnl5d9JfzSHgzPIh7GMP-aw@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 559396`
Commit: [`25ec4b51e0d3c671b9f3aa4d3d0d43fa2554077a`](https://github.com/NixOS/nixpkgs/commit/25ec4b51e0d3c671b9f3aa4d3d0d43fa2554077a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/25ec4b51e0d3c671b9f3aa4d3d0d43fa2554077a..pull/559396/head))
Merge: [`f555ad7feb45fac7938f651034d6c190b88efcfa`](https://github.com/NixOS/nixpkgs/commit/f555ad7feb45fac7938f651034d6c190b88efcfa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41119816316/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/52z70ja9gng3kqf0hpsvyy5d12h3f8d8-byobu-7.22
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d26cdx5kafj43dwscslb3xlnlgq98rbs-byobu-7.22
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mdi3f0fxlq8jz35z1a3dm0ffzlkirz93-byobu-7.22
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- byobu

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- byobu

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- byobu
