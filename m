From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyway: 13.3.0 -> 13.15.0
Date: Tue, 03 Nov 2026 10:58:01 +0000
Message-ID: <581173.c6601919296@nixpkgs.nixlore.dev>
In-Reply-To: <581173@nixpkgs.nixlore.dev>
References: <581173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581173#issuecomment-6601919296
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261103105801.Dd2fs8MvpYx1MTh4RaU1SU6s8tgYnfIQ1mxFIh3qr2o@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581173`
Commit: [`d823510f3b59fcb4c185b5cb83827646d1e5821a`](https://github.com/NixOS/nixpkgs/commit/d823510f3b59fcb4c185b5cb83827646d1e5821a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d823510f3b59fcb4c185b5cb83827646d1e5821a..pull/581173/head))
Merge: [`9754db55d4da74d7e149c35d671faf1e74a58d20`](https://github.com/NixOS/nixpkgs/commit/9754db55d4da74d7e149c35d671faf1e74a58d20)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41622174909/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j3wpvsak3jpzlwj8h98c8kh72qa5glgv-flyway-13.12.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vfakx0xl2ydbc40m3jbi57fn5hz9sg8p-flyway-13.12.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/90r3fkz9hzxybxv2v8z7cas5rgk15r23-flyway-13.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- flyway

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- flyway

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- flyway
