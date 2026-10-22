From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yeswiki: 4.6.7 -> 4.8.1
Date: Thu, 22 Oct 2026 07:33:47 +0000
Message-ID: <568720.c6335347715@nixpkgs.nixlore.dev>
In-Reply-To: <568720@nixpkgs.nixlore.dev>
References: <568720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568720#issuecomment-6335347715
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022073347.XhsJBjeOiiEAbzwYjkaBVaHMwBfyPFPIrZKBd2igANM@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568720`
Commit: [`b8359f4f759c9989e9f67e22c4948bab0119cf56`](https://github.com/NixOS/nixpkgs/commit/b8359f4f759c9989e9f67e22c4948bab0119cf56) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b8359f4f759c9989e9f67e22c4948bab0119cf56..pull/568720/head))
Merge: [`c9c8448fa2675b1759d67423849585a3820c4653`](https://github.com/NixOS/nixpkgs/commit/c9c8448fa2675b1759d67423849585a3820c4653)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39638583312/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l5wg6iv0x4ch01q4915sxj2rw2za5c81-yeswiki-4.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xqraw09sq4zf0pbbz721zwj3d8skf0va-yeswiki-4.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r24qlgyafp14lmajzg88hhpccs7jns49-yeswiki-4.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yeswiki

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yeswiki

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- yeswiki
