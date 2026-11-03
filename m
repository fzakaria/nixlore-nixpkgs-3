From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-scala: 0.26.3 -> 0.26.15
Date: Tue, 03 Nov 2026 07:44:22 +0000
Message-ID: <581884.c6598179817@nixpkgs.nixlore.dev>
In-Reply-To: <581884@nixpkgs.nixlore.dev>
References: <581884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581884#issuecomment-6598179817
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261103074422.Yqq0SSMLwZlihHLR4T7yYZvblRdbE22mKT9fBjc_udg@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581884`
Commit: [`e87b32de9bd407fbf6b83e9f186906dd6bbd9d38`](https://github.com/NixOS/nixpkgs/commit/e87b32de9bd407fbf6b83e9f186906dd6bbd9d38) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e87b32de9bd407fbf6b83e9f186906dd6bbd9d38..pull/581884/head))
Merge: [`879930d2994f240670dccd8a99b04ee0d9b803d1`](https://github.com/NixOS/nixpkgs/commit/879930d2994f240670dccd8a99b04ee0d9b803d1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41596106506/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kyjkh0xm4lqv6rlibgb5j28d1qa4b5fz-python3.13-tree-sitter-scala-0.26.4-dist \
  /nix/store/lnda18qppjc99lswfi4px49z49ylsnx6-diffsitter-0.8.4 \
  /nix/store/vaj0piw818d7l3krkk7hs5v6c62n56d5-graphify-0.9.91 \
  /nix/store/jil53dz4ac30rbszsn4crqaj3yqx4xjp-python3.14-tree-sitter-scala-0.26.4-dist \
  /nix/store/ddqqlp437hsidpbkw4l2zc8lzpfdrr25-steelix-0-unstable-2026-10-22 \
  /nix/store/9k6rw5cx4rsvwaacgwb118ifz57y2p15-evil-helix-20250915 \
  /nix/store/17bzvzc6nwkmp7p8rg43xmgwld4j8idj-python3.14-tree-sitter-scala-0.26.4 \
  /nix/store/n2c5kn773pw62yxn835l9c9b65agblzk-helix-25.07.1 \
  /nix/store/qc4jwmcj16nfid21m4sqnqqlvamm2z4j-python3.13-tree-sitter-scala-0.26.4 \
  /nix/store/l248inb63mj55dy7pz22l7mbqqc3893k-graphify-0.9.91-dist \
  /nix/store/0y8c18axpfashk6r5fh50720b3hjxm0v-tree-sitter-scala-0.26.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/26nriqgl6q6nnj6zr0976priin8d5sgf-python3.14-tree-sitter-scala-0.26.4-dist \
  /nix/store/md7cwgna509h8gri6fhk8p0v1p1i7qp3-steelix-0-unstable-2026-10-22 \
  /nix/store/nhvxbqw4dicxv2y2wy9agvr7phzc6s96-python3.13-tree-sitter-scala-0.26.4-dist \
  /nix/store/i6bw51nvj37ylf1a2lblm120yjimazms-graphify-0.9.91 \
  /nix/store/i8i5nl712rmhrdqnwzhiw9dnpanr8qxk-python3.14-tree-sitter-scala-0.26.4 \
  /nix/store/c515jx1f7k07fibs61swds1i3vv70dwq-evil-helix-20250915 \
  /nix/store/8f7nam1ljcnvi3w78flj981wyhbn53zk-graphify-0.9.91-dist \
  /nix/store/317pkzq1nq7mfvcncfyz1283q70pdagw-python3.13-tree-sitter-scala-0.26.4 \
  /nix/store/bhkq6b0idry3dkdh7b5lx5swbrkhlb1d-helix-25.07.1 \
  /nix/store/d66wi75791g1h80cjj8nyk7lx8lff1hs-tree-sitter-scala-0.26.4 \
  /nix/store/74zhbqlkrlpiyz6n3sz48nsaragpk21p-diffsitter-0.8.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/84d6b40sg14ajhisd4idwj74damflnww-helix-25.07.1 \
  /nix/store/gdg4k2c3z6ga47k6min8vjkh8xn01jh0-steelix-0-unstable-2026-10-22 \
  /nix/store/aps4nrkknbrj9zx78w2m9jdxkxjy9m5f-evil-helix-20250915 \
  /nix/store/m8lmbj7kk2vz02w38d9fa530ncmym1qa-python3.14-tree-sitter-scala-0.26.4 \
  /nix/store/0hgv6670502v78a8fd3vxm3wxfq0hq5w-graphify-0.9.91-dist \
  /nix/store/0p0ix6wl4yn3kn2p21agafpxy94qydyr-python3.13-tree-sitter-scala-0.26.4-dist \
  /nix/store/50mk3c51iydxc1s8sryzdy1irsvns51n-diffsitter-0.8.4 \
  /nix/store/fg5q71riwmn00rpw4xbrcd6v844wqxpv-graphify-0.9.91 \
  /nix/store/q68jrwc2yp74j9wb3hzf8l8gdmwqzh9w-tree-sitter-scala-0.26.4 \
  /nix/store/yg59b15jrjz8p1df6yz6qd1qkq8vdgpl-python3.13-tree-sitter-scala-0.26.4 \
  /nix/store/5kcc5gx8p07vp42zins56rngrb8czv4w-python3.14-tree-sitter-scala-0.26.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-scala
- python314Packages.tree-sitter-grammars.tree-sitter-scala
- tree-sitter-grammars.tree-sitter-scala
- steelix
- graphify

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- diffsitter
- evil-helix
- helix
- python314Packages.tree-sitter-grammars.tree-sitter-scala
- python313Packages.tree-sitter-grammars.tree-sitter-scala
- tree-sitter-grammars.tree-sitter-scala
- graphify
- steelix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 8 packages built:

- diffsitter
- evil-helix
- graphify
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-scala
- python314Packages.tree-sitter-grammars.tree-sitter-scala
- steelix
- tree-sitter-grammars.tree-sitter-scala
