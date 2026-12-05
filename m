From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.eyed3: 0.9.9 -> 0.9.11
Date: Sat, 05 Dec 2026 05:09:00 +0000
Message-ID: <597740.c7432407471@nixpkgs.nixlore.dev>
In-Reply-To: <597740@nixpkgs.nixlore.dev>
References: <597740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597740#issuecomment-7432407471
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205050900.bL8Ii5gYwb9ivaB_gkGj3E345nxTLlJU0cV6dzon8aE@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`4e26157`](https://github.com/Defelo/nixpkgs-review-gha/commit/4e26157014bd1c69d0854dbf54c243ef717f5549))

Command: `nixpkgs-review pr 597740`
Commit: [`11b7a93ad180fc7fc170169eafeeb7424c8163c1`](https://github.com/NixOS/nixpkgs/commit/11b7a93ad180fc7fc170169eafeeb7424c8163c1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/11b7a93ad180fc7fc170169eafeeb7424c8163c1..pull/597740/head))
Merge: [`62276f88bfd0a8b5052154a8867f1bcbe6eb6c2b`](https://github.com/NixOS/nixpkgs/commit/62276f88bfd0a8b5052154a8867f1bcbe6eb6c2b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47482122381/attempts/1

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nk2n6ck570sc3s53xn1mqig4a48l9rs3-python3.14-eyed3-0.9.10 \
  /nix/store/w94l0xqabs0rim47qw2s634i6jm37fs0-eartag-1.0.3 \
  /nix/store/igwvc9l69nfddlcyc9xkhqd87rgj7p2y-python3.13-eyed3-0.9.10-dist \
  /nix/store/shcbq5n87jz0042wfaxn7sx4zmqg8x4l-python3.14-eyed3-0.9.10 \
  /nix/store/xf04cw0wj4gv46a3pijcjflcjhmxbrz4-abcde-2.9.3 \
  /nix/store/w5vc4a5f1ygc53gjf1i0ajhwljdaav88-xapp-thumbnailers-1.2.10 \
  /nix/store/2h1n9iyqa54gpvyfrg6jzjidbbvwv8r3-python3.14-eyed3-0.9.10-dist \
  /nix/store/n28armbrkns7af9bk3hrfl7s3y61xhbs-python3.14-eyed3-0.9.10-dist \
  /nix/store/l6v0m2qbd55qqsk5qy7v6j995wbq5n78-python3.13-eyed3-0.9.10
```
---
### `aarch64-linux`

  :x: 1 package failed to build:

- gpodder

  :white_check_mark: 6 packages built:

- eyed3
- abcde
- python313Packages.eyed3
- python314Packages.eyed3
- xapp-thumbnailers
- eartag
