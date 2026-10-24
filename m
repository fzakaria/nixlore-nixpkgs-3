From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crosvm: 0-unstable-2026-08-03 -> 0-unstable-2026-12-18
Date: Sat, 24 Oct 2026 22:10:16 +0000
Message-ID: <551946.c6390157518@nixpkgs.nixlore.dev>
In-Reply-To: <551946@nixpkgs.nixlore.dev>
References: <551946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551946#issuecomment-6390157518
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261024221016.mH_k6W533jOg5Y6Wr4UIYNRArJcztGUxsENnBqcki_o@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 551946`
Commit: [`2122326d76da5e57f63bf911a501288b652eb6b8`](https://github.com/NixOS/nixpkgs/commit/2122326d76da5e57f63bf911a501288b652eb6b8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2122326d76da5e57f63bf911a501288b652eb6b8..pull/551946/head))
Merge: [`cd77ddfc626587ff6d9bef4750aceb0efff33e75`](https://github.com/NixOS/nixpkgs/commit/cd77ddfc626587ff6d9bef4750aceb0efff33e75)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40136561175/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fwk1sx5hmw2zrx13fp0dzfl58nrgjybh-crosvm-0-unstable-2026-10-24-debug \
  /nix/store/r9n3f8qlxhh59sbkhl7vy3nbbdp9an4h-crosvm-0-unstable-2026-10-24
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ydqck1zibwp91fr4vx2ilxq6adlf5mhl-crosvm-0-unstable-2026-10-24-debug \
  /nix/store/w6ln7sl79cph829af2p76cailfm3pfy8-crosvm-0-unstable-2026-10-24
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- crosvm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- crosvm
