From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dashbeam: init at 0.7.4
Date: Sat, 19 Dec 2026 04:30:49 +0000
Message-ID: <576756.c7860862721@nixpkgs.nixlore.dev>
In-Reply-To: <576756@nixpkgs.nixlore.dev>
References: <576756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576756#issuecomment-7860862721
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219043049.j1N9gxZBDyExDPqYM65Mte7vtlB5jzO9bvvxoTuKxWI@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 576756`
Commit: [`50c143a2bb5c29107b44a0f8d0daa3bdead48f46`](https://github.com/NixOS/nixpkgs/commit/50c143a2bb5c29107b44a0f8d0daa3bdead48f46) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/50c143a2bb5c29107b44a0f8d0daa3bdead48f46..pull/576756/head))
Merge: [`c412252920e0f7d082431bcb035ebba791d465ae`](https://github.com/NixOS/nixpkgs/commit/c412252920e0f7d082431bcb035ebba791d465ae)

Triggered by @mtul0729 (52401682)
Logs: https://github.com/mtul0729/nixpkgs-review-gha/actions/runs/50441767636/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/1qxf0lj3r3lpli8hncl63l0hzx2pz66x-dashbeam-cli-0.7.4 \
  /nix/store/n0gi8nc8068jk3r0n2mbgd4zifs7ybfj-dashbeam-0.7.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/xr44v3jgjaln462qddq5d3knzv3prv42-dashbeam-0.7.4 \
  /nix/store/bz3yjybgfl68c9km8x1h2y3317amrnbj-dashbeam-cli-0.7.4
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- dashbeam-cli
- dashbeam

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- dashbeam-cli
- dashbeam

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
