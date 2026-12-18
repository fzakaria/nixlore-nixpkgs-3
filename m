From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fscan: 2.2.3 -> 2.2.4
Date: Fri, 18 Dec 2026 04:50:17 +0000
Message-ID: <604049.c7830554949@nixpkgs.nixlore.dev>
In-Reply-To: <604049@nixpkgs.nixlore.dev>
References: <604049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604049#issuecomment-7830554949
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`248a013`](https://github.com/Defelo/nixpkgs-review-gha/commit/248a013a1e60cb18f6897786390361906cec2404))

Command: `nixpkgs-review pr 604049`
Commit: [`5de6933eb9d6419268eec6f6c1df1ba42d98a35d`](https://github.com/NixOS/nixpkgs/commit/5de6933eb9d6419268eec6f6c1df1ba42d98a35d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5de6933eb9d6419268eec6f6c1df1ba42d98a35d..pull/604049/head))
Merge: [`05278a845181680da770f991f717970592b75b4e`](https://github.com/NixOS/nixpkgs/commit/05278a845181680da770f991f717970592b75b4e)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/50226775703/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/j6z363p57r97dqn4gk4q0bzdv17c36nz-fscan-2.2.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/lfzmzaigxmny57n9gp3kf0v7pjg5yl8y-fscan-2.2.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/a5bixqj7kwi408iv2vasm61vs6zn1wd3-fscan-2.2.4
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- fscan

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- fscan

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- fscan
