From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-guest-oslogin: 20260214.00 -> 20261216.00
Date: Fri, 06 Nov 2026 02:02:02 +0000
Message-ID: <562172.c6674846282@nixpkgs.nixlore.dev>
In-Reply-To: <562172@nixpkgs.nixlore.dev>
References: <562172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562172#issuecomment-6674846282
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261106020202.pVK315ZuyzhLhds23MXr88FcMyTvwCgw9mremFM0Ezc@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 562172`
Commit: [`59f6ddaea0aefadf04a1d6b4a017d9e3b37547e8`](https://github.com/NixOS/nixpkgs/commit/59f6ddaea0aefadf04a1d6b4a017d9e3b37547e8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/59f6ddaea0aefadf04a1d6b4a017d9e3b37547e8..pull/562172/head))
Merge: [`fab39900899ceee273ce4e31384b1fe6e191acae`](https://github.com/NixOS/nixpkgs/commit/fab39900899ceee273ce4e31384b1fe6e191acae)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42147303493/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hkfw1ixwbqf7byfc3mxjcng7xp0wmkw5-guest-agent-20230821.00 \
  /nix/store/ljj6qz1fvnc5iji6d4583rhhmnhhlqps-google-guest-oslogin-20261029.00
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jv8d4qd2g5dcmrz3kwwzxnl5051qyfcr-google-guest-oslogin-20261029.00 \
  /nix/store/0040n3aqnvkg4b5lc2wkaa2sm4l92f3p-guest-agent-20230821.00
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- google-guest-oslogin
- google-guest-agent

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- google-guest-oslogin
- google-guest-agent
