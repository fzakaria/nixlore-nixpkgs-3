From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-matlab: 1.3.1-unstable-2026-08-26 -> 1.3.6-unstable-2026-12-25
Date: Thu, 12 Nov 2026 19:25:21 +0000
Message-ID: <586761.c6833681542@nixpkgs.nixlore.dev>
In-Reply-To: <586761@nixpkgs.nixlore.dev>
References: <586761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586761#issuecomment-6833681542
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112192521.2ratmKsqwdxpCrMvGVyOG2NfMvHIYdonCMWRqwGwccE@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586761`
Commit: [`7aaf1f3385657039d97c5e68b65f0b38f720b934`](https://github.com/NixOS/nixpkgs/commit/7aaf1f3385657039d97c5e68b65f0b38f720b934) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7aaf1f3385657039d97c5e68b65f0b38f720b934..pull/586761/head))
Merge: [`b8a50f1817c682ade58d7c97f2f5ef9a5bedf797`](https://github.com/NixOS/nixpkgs/commit/b8a50f1817c682ade58d7c97f2f5ef9a5bedf797)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43287353589/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hj8s16ykggj292nlr9xbmwl24rv22yqg-tree-sitter-matlab-1.3.3-unstable-2026-11-06 \
  /nix/store/ffjj9kliff515i3ddk9vk60hakyl8mqw-python3.13-tree-sitter-matlab-1.3.3+unstable20261106 \
  /nix/store/yz4ac0p6w6mll7lzyin6x26hw88jf0x8-diffsitter-0.8.4 \
  /nix/store/q8nbzvkvyd93rv7l2v0d6hkk7h28s5yi-helix-25.07.1 \
  /nix/store/15qmdjwvwj56hpmgxjfc0jlaah2qqxdr-python3.13-tree-sitter-matlab-1.3.3+unstable20261106-dist \
  /nix/store/x1slpfaa5hdfx2y4n6h6znd0kqb7bljr-python3.14-tree-sitter-matlab-1.3.3+unstable20261106-dist \
  /nix/store/ysql2dv5j07k5l91f3sk34da5gn34wyl-evil-helix-20250915 \
  /nix/store/xig5i1g5icglgh9c2khyp2h8qjx7c2z6-steelix-0-unstable-2026-10-22 \
  /nix/store/9siik0wr6lsfwzr0c5ddpjhh1jg6n268-python3.14-tree-sitter-matlab-1.3.3+unstable20261106
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qfns23w3y38wqyfw59bi9rb4zzv4ac71-steelix-0-unstable-2026-10-22 \
  /nix/store/wm0b6v92mk2kc2xbzf1h4qw1f2p7hfhc-python3.13-tree-sitter-matlab-1.3.3+unstable20261106-dist \
  /nix/store/s0lskafn42jypwnasc6xbps7ymmdnbv1-tree-sitter-matlab-1.3.3-unstable-2026-11-06 \
  /nix/store/cvs4jjamkkamjkp6hzk6hwfx36f2gh8w-evil-helix-20250915 \
  /nix/store/ya06friz3039kca5mhdijslxshyjgs0y-python3.14-tree-sitter-matlab-1.3.3+unstable20261106 \
  /nix/store/4p7kyrc9k922k0bbd4lsqj0jrkly1l9d-python3.13-tree-sitter-matlab-1.3.3+unstable20261106 \
  /nix/store/3hy9slryf0l5hjxk3rd5y79in94n6s5k-helix-25.07.1 \
  /nix/store/hnz2hjx3wwfh6c9vb74sn7j15v0ahz7h-python3.14-tree-sitter-matlab-1.3.3+unstable20261106-dist \
  /nix/store/baz61q1r4d2cwyywrci5qvmhrz2z1rpd-diffsitter-0.8.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vr7fc48si095w59x0mw5xab3hs72jiz6-helix-25.07.1 \
  /nix/store/hxnx4552n05n6as3991nh5pd82bz6q1p-steelix-0-unstable-2026-10-22 \
  /nix/store/9i0f09cl3im6g72kxyjk861x1473qh9i-evil-helix-20250915 \
  /nix/store/sk2klihxk4b31whg7ylli5d1mcdxgd5r-python3.13-tree-sitter-matlab-1.3.3+unstable20261106 \
  /nix/store/5ndvh75j6mql716psgbpgr25384qa1b7-diffsitter-0.8.4 \
  /nix/store/99y3mi0lq9z183lnx1kmf9awypnxy23a-python3.14-tree-sitter-matlab-1.3.3+unstable20261106 \
  /nix/store/inq5s3qwb0zkqxpwchga69gy22b5z263-tree-sitter-matlab-1.3.3-unstable-2026-11-06 \
  /nix/store/10kyli61mw53g8jdp869f067pnil8xyd-python3.14-tree-sitter-matlab-1.3.3+unstable20261106-dist \
  /nix/store/6hm1j8n59gc2hpzc07c5j58kava4dan6-python3.13-tree-sitter-matlab-1.3.3+unstable20261106-dist
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- helix
- diffsitter
- evil-helix
- steelix
- tree-sitter-grammars.tree-sitter-matlab
- python314Packages.tree-sitter-grammars.tree-sitter-matlab
- python313Packages.tree-sitter-grammars.tree-sitter-matlab

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-matlab
- python313Packages.tree-sitter-grammars.tree-sitter-matlab
- python314Packages.tree-sitter-grammars.tree-sitter-matlab

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-matlab
- python314Packages.tree-sitter-grammars.tree-sitter-matlab
- steelix
- tree-sitter-grammars.tree-sitter-matlab
