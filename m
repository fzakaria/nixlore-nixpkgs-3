From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angular-language-server: 22.1.0 -> 22.3.0
Date: Wed, 21 Oct 2026 10:45:08 +0000
Message-ID: <569671.c6314047265@nixpkgs.nixlore.dev>
In-Reply-To: <569671@nixpkgs.nixlore.dev>
References: <569671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569671#issuecomment-6314047265
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021104508.fvUPEAPciaGoI3sUgq1QKf4ndaBojQFqIWxw3-3kQkc@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569671`
Commit: [`bbafffb078b2d3bdf5d9c1b274e73ad67f635b5a`](https://github.com/NixOS/nixpkgs/commit/bbafffb078b2d3bdf5d9c1b274e73ad67f635b5a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bbafffb078b2d3bdf5d9c1b274e73ad67f635b5a..pull/569671/head))
Merge: [`158f5161d81a77b049a157ba7544dcc1e4aefc90`](https://github.com/NixOS/nixpkgs/commit/158f5161d81a77b049a157ba7544dcc1e4aefc90)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39586310851/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4awrcgwxlk4lymmcyx3rvbz6jcd198p2-angular-language-server-22.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ln6ikbgrjz4gc6rdy9f1p0qfrawsjvqz-angular-language-server-22.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fl2mkd3608gzfa0d9nka9cp0m3zd55yj-angular-language-server-22.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- angular-language-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- angular-language-server

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- angular-language-server
