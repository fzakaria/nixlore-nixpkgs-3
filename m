From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dashbeam: init at 0.7.4
Date: Sat, 19 Dec 2026 07:41:38 +0000
Message-ID: <576756.c7863293238@nixpkgs.nixlore.dev>
In-Reply-To: <576756@nixpkgs.nixlore.dev>
References: <576756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576756#issuecomment-7863293238
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 576756`
Commit: [`4d6402656929fe0832e89c1b749c88fd5adec70f`](https://github.com/NixOS/nixpkgs/commit/4d6402656929fe0832e89c1b749c88fd5adec70f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d6402656929fe0832e89c1b749c88fd5adec70f..pull/576756/head))
Merge: [`ac822b397e854753cd9b67701520f4feebfd9fa8`](https://github.com/NixOS/nixpkgs/commit/ac822b397e854753cd9b67701520f4feebfd9fa8)

Triggered by @mtul0729 (52401682)
Logs: https://github.com/mtul0729/nixpkgs-review-gha/actions/runs/50459294645/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/q2i3j37d2aff7a0cjw3kzag5p2a8sras-dashbeam-cli-0.7.4 \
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
  /nix/store/8f4msgdyqgjzkbwwnh82paczcixvcz8d-dashbeam-cli-0.7.4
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
