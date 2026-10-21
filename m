From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micronaut: 5.1.5 -> 5.2.9
Date: Wed, 21 Oct 2026 19:36:33 +0000
Message-ID: <568298.c6324832131@nixpkgs.nixlore.dev>
In-Reply-To: <568298@nixpkgs.nixlore.dev>
References: <568298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568298#issuecomment-6324832131
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021193633.kkckYCLE0ipuLwGJy0dcsWra8n7DrPszBUbe5d3SU7o@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568298`
Commit: [`c7418b9eb44712c23e12d1f1c55e76dd5446c785`](https://github.com/NixOS/nixpkgs/commit/c7418b9eb44712c23e12d1f1c55e76dd5446c785) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c7418b9eb44712c23e12d1f1c55e76dd5446c785..pull/568298/head))
Merge: [`6e5632007ce8b8959eb1132e26bd8f70d173346a`](https://github.com/NixOS/nixpkgs/commit/6e5632007ce8b8959eb1132e26bd8f70d173346a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39660351612/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d55x10zkf5brhq210xdprkj06fw9rwp6-micronaut-5.2.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fdiyi6ifskplnkf9335l93wdidxk34c7-micronaut-5.2.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w1pkn4jjr8xch6zwbinmjj1bmiw225na-micronaut-5.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- micronaut

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- micronaut

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- micronaut
