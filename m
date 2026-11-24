From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-vhdl: 2.0.3-unstable-2026-10-24 -> 2.1.1-unstable-2026-12-12
Date: Tue, 24 Nov 2026 05:28:28 +0000
Message-ID: <592308.c7122981065@nixpkgs.nixlore.dev>
In-Reply-To: <592308@nixpkgs.nixlore.dev>
References: <592308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592308#issuecomment-7122981065
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124052828.QYYC-BzdWCffhYgnCzB3DlsYeLZNgUwwGtP7cEqKmPw@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592308`
Commit: [`3373d8604bde9569a17043d5f503b39921b1e083`](https://github.com/NixOS/nixpkgs/commit/3373d8604bde9569a17043d5f503b39921b1e083) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3373d8604bde9569a17043d5f503b39921b1e083..pull/592308/head))
Merge: [`0ea24ddb21b017f3d388b3ce710e4b15cc306aa1`](https://github.com/NixOS/nixpkgs/commit/0ea24ddb21b017f3d388b3ce710e4b15cc306aa1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45332131748/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dxl87m7n6gkk48wlsxjmndjm1nnbvaij-python3.14-tree-sitter-vhdl-2.1.0+unstable20261115-dist \
  /nix/store/yn2a4y6x97nvhnb6qpw1ba2x9inr8d0d-steelix-0-unstable-2026-10-22 \
  /nix/store/xgx1ny8bbq1k0759y747wpwvl0nd99hz-evil-helix-20250915 \
  /nix/store/827khkx7shbq0bm8v64zlq79dklwgijn-diffsitter-0.8.4 \
  /nix/store/iff1lb8lzp534v52z7n6fxgshp393xb9-python3.13-tree-sitter-vhdl-2.1.0+unstable20261115-dist \
  /nix/store/bd6w3a1wmwy3ya9194wr1yh0xk55svk4-python3.14-tree-sitter-vhdl-2.1.0+unstable20261115 \
  /nix/store/hkjk5n84pdhkbz7jj2p5py5mngz7x00h-helix-25.07.1 \
  /nix/store/di4gpn658ks2k0jrz4gwmgif3a4xcjcd-python3.13-tree-sitter-vhdl-2.1.0+unstable20261115 \
  /nix/store/yrmylk20qzq2i69ynyv3z5j0fnqpjxsa-tree-sitter-vhdl-2.1.0-unstable-2026-11-15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f3hqaw4lpvla4nl3jdlx2mkrsrky7llk-helix-25.07.1 \
  /nix/store/vh74c40rn6n393kn4bl957ibhgcyf82d-python3.14-tree-sitter-vhdl-2.1.0+unstable20261115-dist \
  /nix/store/rsdf8zx3kyjd0n93aqjkqdqaq5q8ngx0-evil-helix-20250915 \
  /nix/store/xcigyc0hyskjp5y312x3al4mimpcnmvq-steelix-0-unstable-2026-10-22 \
  /nix/store/78yklj4d951xlb9lqp1vcdildci54091-python3.13-tree-sitter-vhdl-2.1.0+unstable20261115-dist \
  /nix/store/492597ssmac27ria4776xa8780sqqv1p-python3.13-tree-sitter-vhdl-2.1.0+unstable20261115 \
  /nix/store/wp0p4syrl5hi314xiwfs6cixdj6lzkd0-tree-sitter-vhdl-2.1.0-unstable-2026-11-15 \
  /nix/store/7vjk5gkq5k8nch5bxg9yyly648w7xxzc-diffsitter-0.8.4 \
  /nix/store/vsi6hfifhgwsvzia4hk8yxk0hwpn0laq-python3.14-tree-sitter-vhdl-2.1.0+unstable20261115
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/36agrzaw2jjl198xm7qqk7nq5fgk9kis-python3.13-tree-sitter-vhdl-2.1.0+unstable20261115-dist \
  /nix/store/sy8vv53j4m04y2dyph46m1pvi6dz5860-helix-25.07.1 \
  /nix/store/blssf94q8jzpjqayvg1x5q2vqc14ih6n-steelix-0-unstable-2026-10-22 \
  /nix/store/p2rd9dj5gs47j29fkv20qb9rm5sc8zaj-evil-helix-20250915 \
  /nix/store/jbc9cq5gcfnwfrnbvrhhimvq84dlv6gg-diffsitter-0.8.4 \
  /nix/store/z4l5mkfn762rd0h94lfks5hm3w0r43m0-python3.14-tree-sitter-vhdl-2.1.0+unstable20261115-dist \
  /nix/store/lwjffyy2z7rhfzfvp27a5vapl4j8ykdy-python3.14-tree-sitter-vhdl-2.1.0+unstable20261115 \
  /nix/store/h0ikd42fb726pn14yhf064ngxwvs0s96-python3.13-tree-sitter-vhdl-2.1.0+unstable20261115 \
  /nix/store/m4sjpznlnqap5lqa50719sj2dxxsiplx-tree-sitter-vhdl-2.1.0-unstable-2026-11-15
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- helix
- evil-helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-vhdl
- python314Packages.tree-sitter-grammars.tree-sitter-vhdl
- python313Packages.tree-sitter-grammars.tree-sitter-vhdl

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-vhdl
- python313Packages.tree-sitter-grammars.tree-sitter-vhdl
- python314Packages.tree-sitter-grammars.tree-sitter-vhdl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-vhdl
- python314Packages.tree-sitter-grammars.tree-sitter-vhdl
- steelix
- tree-sitter-grammars.tree-sitter-vhdl
