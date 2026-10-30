From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gdown: 6.5.2 -> 7.0.0
Date: Fri, 30 Oct 2026 16:08:20 +0000
Message-ID: <575181.c6527414624@nixpkgs.nixlore.dev>
In-Reply-To: <575181@nixpkgs.nixlore.dev>
References: <575181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575181#issuecomment-6527414624
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030160820.VQxQKcyXZfZYJ4CSGVyMGUOSDctAdxDX7avwvTJbbDE@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 575181`
Commit: [`693cbd89585b6ff035110b11b6bac7e2b3238ec2`](https://github.com/NixOS/nixpkgs/commit/693cbd89585b6ff035110b11b6bac7e2b3238ec2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/693cbd89585b6ff035110b11b6bac7e2b3238ec2..pull/575181/head))
Merge: [`4094f508dd0d3a3594f404e8ef74d1e268e81586`](https://github.com/NixOS/nixpkgs/commit/4094f508dd0d3a3594f404e8ef74d1e268e81586)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41075687526/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lln3jxvhm4zm70x1h5qad273kpkzgrj3-python3.14-gdown-6.5.1 \
  /nix/store/czjj1jk1hwwp1hz1z7g5a86s1xrcsa7q-python3.13-gdown-6.5.1-dist \
  /nix/store/h2b0wag23xjrk2yj4ahn5yy42ilagizh-python3.13-retina-face-0.0.17-dist \
  /nix/store/388jynn1kj5ydyqn7qxq4b45mvcx7lln-python3.14-gdown-6.5.1 \
  /nix/store/zfjl4a65nxnba4vil1p6flrjpy0scqjs-python3.14-gdown-6.5.1-dist \
  /nix/store/2lwx56f8y45ldyj1s9d1w3ndfi2fkps0-python3.13-retina-face-0.0.17 \
  /nix/store/pyb6i3sd2qk2hvvd9wr8apws6b0v738n-python3.13-gdown-6.5.1 \
  /nix/store/g90ai7j616nsljjd2dn5nj0c9icijknm-python3.13-deepface-0.0.100-dist \
  /nix/store/ikb1saiy8mb1lprn677zdzc1dfq9y8pq-python3.14-gdown-6.5.1-dist \
  /nix/store/6y3a4ydjqfnfi11zqmywz1gmvbyhzc3d-python3.13-deepface-0.0.100
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yh10m0x2nxp2p3xzzx32b77ijpwcwlc2-python3.14-gdown-6.5.1-dist \
  /nix/store/4ivrq3jzh1bhs776wjkl6a54ab1qx4vi-python3.13-deepface-0.0.100 \
  /nix/store/hb176xbvjrd55q356l91xyz33mj2qn17-python3.14-gdown-6.5.1-dist \
  /nix/store/94jmvc8gb8lc2yyxp69x6wm6vli1jrls-python3.14-gdown-6.5.1 \
  /nix/store/s40ick65bwbbgvl2x19pcwp811j81s3l-python3.13-retina-face-0.0.17 \
  /nix/store/ibd7iskkd37j6fvhgzq9xx73w1aaav9q-python3.14-gdown-6.5.1 \
  /nix/store/3k5nwlgfkw6nyzzmwi8qlrfhny97laq5-python3.13-retina-face-0.0.17-dist \
  /nix/store/y2prsjifn919x392vx52mxk5zm8bvlnz-python3.13-gdown-6.5.1-dist \
  /nix/store/q1n3zi94g6hmma2igv6nyprb9mh409d2-python3.13-gdown-6.5.1 \
  /nix/store/y00by94a3awpn6hg1dag3b1lzpkr1d6f-python3.13-deepface-0.0.100-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- gdown
- python313Packages.gdown
- python314Packages.gdown
- python313Packages.retina-face
- python313Packages.deepface

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- gdown
- python313Packages.gdown
- python314Packages.gdown
- python313Packages.retina-face
- python313Packages.deepface

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- gdown
- python313Packages.gdown
- python314Packages.gdown
