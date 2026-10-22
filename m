From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djlint: 1.44.2 -> 1.54.9
Date: Thu, 22 Oct 2026 20:49:15 +0000
Message-ID: <561768.c6350996238@nixpkgs.nixlore.dev>
In-Reply-To: <561768@nixpkgs.nixlore.dev>
References: <561768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561768#issuecomment-6350996238
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022204915.I3IBmYzK9VQRvLy7yXcka-svNA3TX7mVIna1RTsQsRM@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561768`
Commit: [`67dc2b3a1927f32345308a2ee6ffc6b94b276e8a`](https://github.com/NixOS/nixpkgs/commit/67dc2b3a1927f32345308a2ee6ffc6b94b276e8a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/67dc2b3a1927f32345308a2ee6ffc6b94b276e8a..pull/561768/head))
Merge: [`d3fb007cf84ba5da4fde4a3a770568364165f534`](https://github.com/NixOS/nixpkgs/commit/d3fb007cf84ba5da4fde4a3a770568364165f534)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39849636028/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a69g7228wp8b62rmb6f43xvfv0w98v90-djlint-1.46.4-dist \
  /nix/store/gcrm7zl5kgjmcmcmq3gcxfkxzsw99g8k-djlint-1.46.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xag6rcvqb219hpr69a6i3idradkq7wqc-djlint-1.46.4 \
  /nix/store/zx5krvyhps5jdyisii2c3z8b2xiynp64-djlint-1.46.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zv0k2asgk6az2gkc8lzi8rrzgs8iqlmy-djlint-1.46.4-dist \
  /nix/store/fnzfr0zrcdpd1fmggn7jdg3m89sfz2cy-djlint-1.46.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- djlint

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- djlint

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- djlint
