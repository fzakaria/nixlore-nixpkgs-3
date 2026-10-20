From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaarli: 0.16.7 -> 0.17.0
Date: Tue, 20 Oct 2026 17:02:09 +0000
Message-ID: <572445.c6296480492@nixpkgs.nixlore.dev>
In-Reply-To: <572445@nixpkgs.nixlore.dev>
References: <572445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572445#issuecomment-6296480492
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261020170209.Nt4oo-mqQUOoeI2svQGJ4bMhrtHkynd3fSYU3QOax74@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572445`
Commit: [`5eef8810bea17da6a0f340d79f6901e8970ceb8f`](https://github.com/NixOS/nixpkgs/commit/5eef8810bea17da6a0f340d79f6901e8970ceb8f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5eef8810bea17da6a0f340d79f6901e8970ceb8f..pull/572445/head))
Merge: [`e23d2023f11cc944cb125c45184616a7b4f85d7a`](https://github.com/NixOS/nixpkgs/commit/e23d2023f11cc944cb125c45184616a7b4f85d7a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39461132205/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jxllf3xh0ka0fl2d2m976g22n0sjxvwp-shaarli-0.16.9 \
  /nix/store/k2d76dr3msq5a0y1py68jgz7yisnzdxl-shaarli-0.16.9-doc
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m01v25adjm0kksrymsamn4715m2ijj8f-shaarli-0.16.9-doc \
  /nix/store/09bma2l2xqlz5w41qijzjgxyvhdalz2d-shaarli-0.16.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vlx5r4yyqf99w9lp8qdh9ailgiqiz8a1-shaarli-0.16.9-doc \
  /nix/store/h8b6pq24n7mwmwrgazxq9g5f5wd3lp0l-shaarli-0.16.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- shaarli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- shaarli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- shaarli
