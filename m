From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vrcvideocacher: 2026.5.2 -> 2026.12.13
Date: Wed, 04 Nov 2026 08:15:19 +0000
Message-ID: <542092.c6626029996@nixpkgs.nixlore.dev>
In-Reply-To: <542092@nixpkgs.nixlore.dev>
References: <542092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542092#issuecomment-6626029996
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104081519.Ro7Xn_NrvT3frdL0QUYvtG_3uPmCmENraPln9dTmIT4@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 542092`
Commit: [`976272e4084fd5948325f1b124f8a305d88ecd33`](https://github.com/NixOS/nixpkgs/commit/976272e4084fd5948325f1b124f8a305d88ecd33) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/976272e4084fd5948325f1b124f8a305d88ecd33..pull/542092/head))
Merge: [`c6e6e4364d64c853bceca8fdd12fd0e0d76f5317`](https://github.com/NixOS/nixpkgs/commit/c6e6e4364d64c853bceca8fdd12fd0e0d76f5317)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41797756877/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ni756c7331zirnv8jg6dmhzihibfbx2a-vrcvideocacher-2026.10.29
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vrcvideocacher

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
