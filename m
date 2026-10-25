From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: 12.20.1 -> 11.119.3
Date: Sun, 25 Oct 2026 02:31:44 +0000
Message-ID: <576119.c6392487554@nixpkgs.nixlore.dev>
In-Reply-To: <576119@nixpkgs.nixlore.dev>
References: <576119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576119#issuecomment-6392487554
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025023144.SkTYe3gFE54WZ2PuoumFjDDycaJNBuqHNXyk1y-j5xM@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576119`
Commit: [`4a3cc178cedcb6cde3be91c0bfe2c4e9d4134636`](https://github.com/NixOS/nixpkgs/commit/4a3cc178cedcb6cde3be91c0bfe2c4e9d4134636) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4a3cc178cedcb6cde3be91c0bfe2c4e9d4134636..pull/576119/head))
Merge: [`80b396bf02e0e35cc1357543cd780c65465fa369`](https://github.com/NixOS/nixpkgs/commit/80b396bf02e0e35cc1357543cd780c65465fa369)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40153571527/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gy50lypdzw1q0fjkclisikgd126vbcax-postman-11.99.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zziq13rxkxw83463p8dzwn9syvy90k94-postman-11.99.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xcaq7hdfwci7q8jz2xqrf0xmx6pdcsb6-postman-11.99.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- postman

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- postman

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- postman
