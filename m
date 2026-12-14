From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-vinput: 2.5.0 -> 3.0.1
Date: Mon, 14 Dec 2026 03:45:01 +0000
Message-ID: <602165.c7686861038@nixpkgs.nixlore.dev>
In-Reply-To: <602165@nixpkgs.nixlore.dev>
References: <602165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602165#issuecomment-7686861038
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214034501.xEAE95TqNb9VyFWZVXXiVrCarArumFCr3qSaJc0wpz8@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 602165`
Commit: [`eb070eb277e60056c0e107c700f93c6d251957ce`](https://github.com/NixOS/nixpkgs/commit/eb070eb277e60056c0e107c700f93c6d251957ce) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eb070eb277e60056c0e107c700f93c6d251957ce..pull/602165/head))
Merge: [`7f65ac0f3249754c164af858612db7f875704cda`](https://github.com/NixOS/nixpkgs/commit/7f65ac0f3249754c164af858612db7f875704cda)

Triggered by @mtul0729 (52401682)
Logs: https://github.com/mtul0729/nixpkgs-review-gha/actions/runs/49205927485/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/jm5j2q7dhmvhvw9ajz65fwnga5rmzx3v-fcitx5-vinput-lite-3.0.1 \
  /nix/store/64wlymg4x69xpd3qm51clpac5yp6f7zf-fcitx5-vinput-3.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/gxarv1gkfzhr783jablsqjx9xql8da3k-fcitx5-vinput-lite-3.0.1 \
  /nix/store/mfffqmf9wahpgvc77syybhmlmn8d3fj2-fcitx5-vinput-3.0.1
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- fcitx5-vinput-lite
- fcitx5-vinput

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- fcitx5-vinput-lite
- fcitx5-vinput
