From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cantools: 45.1.2 -> 46.0.0
Date: Sun, 29 Nov 2026 00:07:37 +0000
Message-ID: <594676.c7247893509@nixpkgs.nixlore.dev>
In-Reply-To: <594676@nixpkgs.nixlore.dev>
References: <594676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594676#issuecomment-7247893509
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129000737.VWXMrNsmingHmmsLHUTqcztxBtkKB41a8xqYax5Hq3Y@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594676`
Commit: [`e90c88dfe10f0208d9d7a8d080959107b71f9c4d`](https://github.com/NixOS/nixpkgs/commit/e90c88dfe10f0208d9d7a8d080959107b71f9c4d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e90c88dfe10f0208d9d7a8d080959107b71f9c4d..pull/594676/head))
Merge: [`f1618ee54c31a84a28ab7457ad80afcb9a815dbe`](https://github.com/NixOS/nixpkgs/commit/f1618ee54c31a84a28ab7457ad80afcb9a815dbe)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46204654212/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pi49fk54jjy8vgyfhjfdfbgfm1bmxlw9-python3.13-cantools-45.2.0-dist \
  /nix/store/fvw7ns8yb5v90gdqm082ldy8r37b3j3d-python3.13-cantools-45.2.0 \
  /nix/store/p2n3yzr6ig95vx7rqmxgl5yvrhqlm1rc-python3.14-cantools-45.2.0-dist \
  /nix/store/pdnjgr8595xz81ghbfs0wdsh1kc1jgvf-python3.14-cantools-45.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1xd93syassvnybx1lpv0i5zxxi96d8zn-python3.13-cantools-45.2.0 \
  /nix/store/hhnh84z4n8xdnc94bnqv0iripva68h7x-python3.13-cantools-45.2.0-dist \
  /nix/store/fg1sz5bjzxy8kd8c5b98wccb6q5wxxcm-python3.14-cantools-45.2.0 \
  /nix/store/jhq6bf13c1vvdddacly9cqj5dxg19jsk-python3.14-cantools-45.2.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.cantools
- python313Packages.cantools

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.cantools
- python313Packages.cantools
