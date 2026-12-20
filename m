From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desync: 1.2.1 -> 1.3.0
Date: Sun, 20 Dec 2026 20:57:44 +0000
Message-ID: <605183.c7894417700@nixpkgs.nixlore.dev>
In-Reply-To: <605183@nixpkgs.nixlore.dev>
References: <605183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605183#issuecomment-7894417700
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`248a013`](https://github.com/Defelo/nixpkgs-review-gha/commit/248a013a1e60cb18f6897786390361906cec2404))

Command: `nixpkgs-review pr 605183`
Commit: [`667445037090217f0ce941148b4091fa98d5ebfc`](https://github.com/NixOS/nixpkgs/commit/667445037090217f0ce941148b4091fa98d5ebfc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/667445037090217f0ce941148b4091fa98d5ebfc..pull/605183/head))
Merge: [`4d981fc0f0d7d83f38c382ccebc02d1f63490a9f`](https://github.com/NixOS/nixpkgs/commit/4d981fc0f0d7d83f38c382ccebc02d1f63490a9f)

Triggered by @matshch (2412121)
Logs: https://github.com/matshch/nixpkgs-review-gha/actions/runs/50678264805/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://matshch.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    matshch.cachix.org-1:5bIS/+S1FWKP7Sc4vX7t61w08MYwwJL4Wyw4HfRw6sU=
  ' \
  /nix/store/81c2jgj8xjflajncy40z6gs5fd9rgyn2-desync-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://matshch.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    matshch.cachix.org-1:5bIS/+S1FWKP7Sc4vX7t61w08MYwwJL4Wyw4HfRw6sU=
  ' \
  /nix/store/azdrx0kf6mjxbsfys21q1a1q6ls9y536-desync-1.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://matshch.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    matshch.cachix.org-1:5bIS/+S1FWKP7Sc4vX7t61w08MYwwJL4Wyw4HfRw6sU=
  ' \
  /nix/store/pqn7ff8ncrsa0qkq85ia9j6jph4dqql3-desync-1.3.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- desync

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- desync

---
### `aarch64-darwin` (sandbox = true)
:white_check_mark: 1 package built:

- desync
