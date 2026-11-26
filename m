From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maltego: 4.14.0 -> 4.15.0
Date: Thu, 26 Nov 2026 02:52:12 +0000
Message-ID: <593054.c7181190739@nixpkgs.nixlore.dev>
In-Reply-To: <593054@nixpkgs.nixlore.dev>
References: <593054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593054#issuecomment-7181190739
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126025212.siw0K-ZmrpJGa-GUUKHjS0wa-PRl61Nt_0FCadVEJ94@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593054`
Commit: [`32e7bf18cb8b3b93c9240b3f485ce752f4dde8a9`](https://github.com/NixOS/nixpkgs/commit/32e7bf18cb8b3b93c9240b3f485ce752f4dde8a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/32e7bf18cb8b3b93c9240b3f485ce752f4dde8a9..pull/593054/head))
Merge: [`f9fd5880cca5ca78f983db1436490aacb8a94218`](https://github.com/NixOS/nixpkgs/commit/f9fd5880cca5ca78f983db1436490aacb8a94218)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45744233944/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2prp20y65fg2ba2dnq3sv46gm7k72vj2-maltego-4.14.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/17hh9b2iv1b0l6dml1f0xrx4jkiap76m-maltego-4.14.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7lvc73fpbm5cabk8dxsf0j000pmkkxzs-maltego-4.14.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- maltego

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- maltego

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- maltego
