From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium-hsts-preload-list: 161.0.8209.2 -> 162.0.8227.1
Date: Sun, 20 Dec 2026 09:22:38 +0000
Message-ID: <604859.c7884142043@nixpkgs.nixlore.dev>
In-Reply-To: <604859@nixpkgs.nixlore.dev>
References: <604859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604859#issuecomment-7884142043
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`248a013`](https://github.com/Defelo/nixpkgs-review-gha/commit/248a013a1e60cb18f6897786390361906cec2404))

Command: `nixpkgs-review pr 604859`
Commit: [`db9bb39ea8078cb3fece36364761c9180c523c60`](https://github.com/NixOS/nixpkgs/commit/db9bb39ea8078cb3fece36364761c9180c523c60) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/db9bb39ea8078cb3fece36364761c9180c523c60..pull/604859/head))
Merge: [`0487e0b9204275d8ebde9f473e9df7b9508de50b`](https://github.com/NixOS/nixpkgs/commit/0487e0b9204275d8ebde9f473e9df7b9508de50b)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/50599892697/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/8v9259kj9aqxn7ryn4v5z1fghy07d001-libhsts-0.1.0 \
  /nix/store/vbl49rh3bqziqh80rpw7lqn2q22hnp7y-wget2-2.2.1-dev \
  /nix/store/bhcyvs0v7has3pgymip81lfvg8i9g0w5-libhsts-0.1.0-dev \
  /nix/store/vrpfpin74ar3mhr901yxhnckb6mcr069-wget2-2.2.1-lib \
  /nix/store/f7h3x0y7vswhjm1wzwcfd266ha7p0hy0-wget2-2.2.1 \
  /nix/store/jfddm8xz6478hmvyfylxn3nq1spqd3bq-chromium-hsts-preload-list-162.0.8227.1 \
  /nix/store/j7dr7whd3151p2hq6dqr18h0y7ix41iz-media-downloader-5.6.8 \
  /nix/store/2fhr0pkjrcrca5r2z6fjgcsszzj479pl-ladybird-0-unstable-2026-11-01
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/67ag388qnhk7sski55zzz79cyyc9f9ww-chromium-hsts-preload-list-162.0.8227.1 \
  /nix/store/d7bwclmb5nxiiwhsvskd91fnchgrimh9-wget2-2.2.1-dev \
  /nix/store/0vqi6x21x57ganrq5k9dx8s2wxni9zva-libhsts-0.1.0 \
  /nix/store/kkbl8l0q1jjkphy92zwixc9s0zwhqqls-libhsts-0.1.0-dev \
  /nix/store/g63kgcpchh72cprainb2wxqy2xrz55h3-ladybird-0-unstable-2026-11-01 \
  /nix/store/xry181j07fix9qcmnbpvh29dv5bqriy2-wget2-2.2.1 \
  /nix/store/gylfpa3m79hms9v2bxc0iz549hz4hppf-media-downloader-5.6.8 \
  /nix/store/snv284i5dk2dd6qi4kn6did9md207ip1-wget2-2.2.1-lib
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/y7iyydr9x13h7kh0wrf0s6kmi664n2j1-libhsts-0.1.0-dev \
  /nix/store/9bk8g1dv3f9rm2m72kfwiadkpqbfm1ak-libhsts-0.1.0 \
  /nix/store/fdzl9blhrhp3dvjksscycpmsfd36dvp0-wget2-2.2.1-lib \
  /nix/store/r38s2ijpiaxsharqlnl275pcr3jh20s8-ladybird-0-unstable-2026-11-01 \
  /nix/store/pcr5qgszaknl97920b9zvwcl88z5yc6y-wget2-2.2.1-dev \
  /nix/store/zrrlp5xpgvpblgbqh2bsbfmajqpwhmzm-wget2-2.2.1 \
  /nix/store/05bdjlvl4bx268j2risqgjcczvpsizfp-chromium-hsts-preload-list-162.0.8227.1
```
---
### `x86_64-linux`
:white_check_mark: 5 packages built:

- chromium-hsts-preload-list
- libhsts
- wget2
- ladybird
- media-downloader

---
### `aarch64-linux`
:white_check_mark: 5 packages built:

- chromium-hsts-preload-list
- libhsts
- wget2
- ladybird
- media-downloader

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- chromium-hsts-preload-list
- ladybird
- libhsts
- wget2
