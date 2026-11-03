From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yay: 13.0.1 -> 13.1.1
Date: Tue, 03 Nov 2026 05:15:39 +0000
Message-ID: <581563.c6596059435@nixpkgs.nixlore.dev>
In-Reply-To: <581563@nixpkgs.nixlore.dev>
References: <581563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581563#issuecomment-6596059435
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261103051539.7ZRHScEZRZYPY8n7qUNl-aqDYcoBha2_g8su-yzo7Fk@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581563`
Commit: [`6a4e96bbb8eb25a956428e00b6cea2cfc1c8c9ae`](https://github.com/NixOS/nixpkgs/commit/6a4e96bbb8eb25a956428e00b6cea2cfc1c8c9ae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6a4e96bbb8eb25a956428e00b6cea2cfc1c8c9ae..pull/581563/head))
Merge: [`e8792ed03cf168f368db0c336a88756204a16f06`](https://github.com/NixOS/nixpkgs/commit/e8792ed03cf168f368db0c336a88756204a16f06)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41582557736/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pz9jj15vz11kj2sfhnkca20dphxlgblv-yay-13.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k3akkm8lmlh4n1q3gk3507rvdz1ljvhm-yay-13.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yay

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yay
