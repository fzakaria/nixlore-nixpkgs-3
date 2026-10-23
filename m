From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-ssh-client-config: 2026.8.20 -> 2026.12.24
Date: Fri, 23 Oct 2026 01:29:52 +0000
Message-ID: <560158.c6355196837@nixpkgs.nixlore.dev>
In-Reply-To: <560158@nixpkgs.nixlore.dev>
References: <560158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560158#issuecomment-6355196837
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023012952.GN0yEvqcMmUS9JPTqbx_hYoMv0w_3syYMcCxW0aZUn4@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 560158`
Commit: [`ca59359cf1911c0e49fb56076746c91e8bbe071a`](https://github.com/NixOS/nixpkgs/commit/ca59359cf1911c0e49fb56076746c91e8bbe071a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ca59359cf1911c0e49fb56076746c91e8bbe071a..pull/560158/head))
Merge: [`c3ad33490ffa98672378b3bba20a69040d590f13`](https://github.com/NixOS/nixpkgs/commit/c3ad33490ffa98672378b3bba20a69040d590f13)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39883725555/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/28z60y8srg04m6cznxqq65r1005wr3al-python3.13-tree-sitter-ssh-client-config-2026.10.15-dist \
  /nix/store/aqdfrkf4q3a7gv4byjwmzaf4z58vv4iv-python3.14-tree-sitter-ssh-client-config-2026.10.15 \
  /nix/store/9n9inyh5akxjv54l1p849hnys7q2772w-tree-sitter-ssh-client-config-2026.10.15 \
  /nix/store/r5qh0pqryrrxi76y8y5316vqbkpfpm3s-steelix-0-unstable-2026-10-18 \
  /nix/store/ayv3n86wmbqc88j3xbllfzdrh5wi4dw3-python3.13-tree-sitter-ssh-client-config-2026.10.15 \
  /nix/store/yjflvn1y04l0kzs7kn0whbkg4v2jqjlh-python3.14-tree-sitter-ssh-client-config-2026.10.15-dist \
  /nix/store/mq4nxmq37z1rlw41kdzf9778chzr46qg-diffsitter-0.8.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/riyfh5z1856ww4255p1lbz7i1abb81pq-python3.14-tree-sitter-ssh-client-config-2026.10.15-dist \
  /nix/store/0mw0llbcs2716i89f7zxw1gkbfy9af7m-python3.13-tree-sitter-ssh-client-config-2026.10.15-dist \
  /nix/store/varnnzansgsfnsl7f98gwc3m4693rmz6-steelix-0-unstable-2026-10-18 \
  /nix/store/mhzy783ym8wf0ccgg2g44gwrnvfgbwi2-diffsitter-0.8.4 \
  /nix/store/acznqyjfpfcrk0c6b5r2bcbwk9w7wszn-python3.14-tree-sitter-ssh-client-config-2026.10.15 \
  /nix/store/qbiqlzgf4a2m3nbzwnnilj5p2xzxkz90-python3.13-tree-sitter-ssh-client-config-2026.10.15 \
  /nix/store/m32sp0jq56fl74ld6j960f6nfdi1nxby-tree-sitter-ssh-client-config-2026.10.15
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qgvzh60s46hisi7q8bmraf5bnnj25psd-steelix-0-unstable-2026-10-18 \
  /nix/store/086hir115ychywfk0iay3n7pb51lsw4g-diffsitter-0.8.4 \
  /nix/store/4y9g06f17sank70z09ch54w6dxh7y40d-python3.13-tree-sitter-ssh-client-config-2026.10.15 \
  /nix/store/cqaxhzf3y2939x22ji54xw2kraa1gfqp-python3.13-tree-sitter-ssh-client-config-2026.10.15-dist \
  /nix/store/iv8kyfj2xnv6lmqhw1a1jzyjdziiqizw-python3.14-tree-sitter-ssh-client-config-2026.10.15 \
  /nix/store/pm66kk69iakmb9hrls15y4p3b70829vi-tree-sitter-ssh-client-config-2026.10.15 \
  /nix/store/p77dbbchzivw71kgyjcagm77g3i5jb0x-python3.14-tree-sitter-ssh-client-config-2026.10.15-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-ssh-client-config
- python314Packages.tree-sitter-grammars.tree-sitter-ssh-client-config
- python313Packages.tree-sitter-grammars.tree-sitter-ssh-client-config

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-ssh-client-config
- python313Packages.tree-sitter-grammars.tree-sitter-ssh-client-config
- python314Packages.tree-sitter-grammars.tree-sitter-ssh-client-config

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- diffsitter
- python313Packages.tree-sitter-grammars.tree-sitter-ssh-client-config
- python314Packages.tree-sitter-grammars.tree-sitter-ssh-client-config
- steelix
- tree-sitter-grammars.tree-sitter-ssh-client-config
