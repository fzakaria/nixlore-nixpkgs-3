From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z13ctl: 1.4.2 -> 1.4.5
Date: Thu, 26 Nov 2026 01:25:27 +0000
Message-ID: <593235.c7179758287@nixpkgs.nixlore.dev>
In-Reply-To: <593235@nixpkgs.nixlore.dev>
References: <593235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593235#issuecomment-7179758287
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126012527.YPTyZzjvh1kWzHvLweilaA0MO02hutMSmUbTosDE-IQ@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593235`
Commit: [`bd229a63d004dace6a7135f25d2bf5354b73aaa8`](https://github.com/NixOS/nixpkgs/commit/bd229a63d004dace6a7135f25d2bf5354b73aaa8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bd229a63d004dace6a7135f25d2bf5354b73aaa8..pull/593235/head))
Merge: [`3d7b61dc81f957f747f00729b29cccf366500c3f`](https://github.com/NixOS/nixpkgs/commit/3d7b61dc81f957f747f00729b29cccf366500c3f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45735343842/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j7kl0fafgkps3z82b44jwxjvbgxlragr-z13ctl-1.4.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/andm01hhq709jm5z1lr25v0yri721hsg-z13ctl-1.4.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- z13ctl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- z13ctl
