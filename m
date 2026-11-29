From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tock: 2.1.0 -> 2.5.0
Date: Sun, 29 Nov 2026 00:09:37 +0000
Message-ID: <594745.c7247916786@nixpkgs.nixlore.dev>
In-Reply-To: <594745@nixpkgs.nixlore.dev>
References: <594745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594745#issuecomment-7247916786
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129000937.Z6lxotGQwVP0novJPZOrpgIso7wg0NBmZg7ogBM_Tf0@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594745`
Commit: [`b15d04f552f99124eadfe71ccdab5511eea0059d`](https://github.com/NixOS/nixpkgs/commit/b15d04f552f99124eadfe71ccdab5511eea0059d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b15d04f552f99124eadfe71ccdab5511eea0059d..pull/594745/head))
Merge: [`f783c640ac008cddff52b6b78a1a1bab0bf3af58`](https://github.com/NixOS/nixpkgs/commit/f783c640ac008cddff52b6b78a1a1bab0bf3af58)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46204099046/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ffjp0yrpgif5gf9pid6vy4vvk9c934m6-tock-2.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iyp939il4ms9bk1949j6jbv0ly2kgkaq-tock-2.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f9cr5cazjynlfvlxp1nf6iaa1hq24452-tock-2.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tock

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tock

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tock
