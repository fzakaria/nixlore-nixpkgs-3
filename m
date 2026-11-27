From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemdgenie: 0.99.0-unstable-2026-11-05 -> 0.99.0-unstable-2026-12-16
Date: Fri, 27 Nov 2026 03:59:52 +0000
Message-ID: <593730.c7209435292@nixpkgs.nixlore.dev>
In-Reply-To: <593730@nixpkgs.nixlore.dev>
References: <593730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593730#issuecomment-7209435292
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127035952.17EJgKl6UtG2shI_QYR03iB4Z2HPMxEIxDnQYbg8uXE@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593730`
Commit: [`ff23f7525c1128d70764675e70a5c5d4922063c7`](https://github.com/NixOS/nixpkgs/commit/ff23f7525c1128d70764675e70a5c5d4922063c7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff23f7525c1128d70764675e70a5c5d4922063c7..pull/593730/head))
Merge: [`4c21fe4cea0471eae90f110d46373483ae3d2b8b`](https://github.com/NixOS/nixpkgs/commit/4c21fe4cea0471eae90f110d46373483ae3d2b8b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45937096302/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/asd2l9knsmf1a8r6ykbl0rj6kpz3lf8k-systemdgenie-0.99.0-unstable-2026-11-24
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6dv4l2r5vnb5jlrciii3ddkblxrzllgl-systemdgenie-0.99.0-unstable-2026-11-24
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- systemdgenie

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- systemdgenie
