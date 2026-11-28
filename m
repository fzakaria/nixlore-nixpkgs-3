From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-cloud: 1.46.0 -> 1.55.0
Date: Sat, 28 Nov 2026 08:59:13 +0000
Message-ID: <594496.c7236937862@nixpkgs.nixlore.dev>
In-Reply-To: <594496@nixpkgs.nixlore.dev>
References: <594496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594496#issuecomment-7236937862
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128085913.8hUPmCZV-Ql5TdRW-qiCKZo7aZVYYWKBD5OLh9RuBiQ@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594496`
Commit: [`15d0c4be01b47d601780d23ac5f96d853f8ba1b8`](https://github.com/NixOS/nixpkgs/commit/15d0c4be01b47d601780d23ac5f96d853f8ba1b8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/15d0c4be01b47d601780d23ac5f96d853f8ba1b8..pull/594496/head))
Merge: [`3dcd88df24ca47d7680a40a0a382b542679c8b46`](https://github.com/NixOS/nixpkgs/commit/3dcd88df24ca47d7680a40a0a382b542679c8b46)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46127849665/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3pfw5gramy0m3s9f1kl4v1y8qkpjccbp-yandex-cloud-1.48.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xcfa49vcl8qnfzran5cj4bvyns1y5m7z-yandex-cloud-1.48.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9dk6x861bpbfl8p2lrybw6xdlpsprw7x-yandex-cloud-1.48.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yandex-cloud

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yandex-cloud

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- yandex-cloud
