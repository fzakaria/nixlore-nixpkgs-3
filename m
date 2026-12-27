From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charles: 5.2.3 -> 5.2.4
Date: Sun, 27 Dec 2026 01:48:56 +0000
Message-ID: <604791.c8109049633@nixpkgs.nixlore.dev>
In-Reply-To: <604791@nixpkgs.nixlore.dev>
References: <604791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604791#issuecomment-8109049633
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`248a013`](https://github.com/Defelo/nixpkgs-review-gha/commit/248a013a1e60cb18f6897786390361906cec2404))

Command: `nixpkgs-review pr 604791`
Commit: [`8a78794cab9a774d8fdd41f97d85c3defc7abaa3`](https://github.com/NixOS/nixpkgs/commit/8a78794cab9a774d8fdd41f97d85c3defc7abaa3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8a78794cab9a774d8fdd41f97d85c3defc7abaa3..pull/604791/head))
Merge: [`8766b23cf9c721957c5c3edb6b981b470e855067`](https://github.com/NixOS/nixpkgs/commit/8766b23cf9c721957c5c3edb6b981b470e855067)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/52025829628/attempts/5

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/bfka5xq840l7rgr0wfh867i292djirkr-charles-5.2.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/yibx5zh7wh1v5qsji3igrhwas1k3sdjx-charles-5.2.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/8psgycnpiw1v34nscw67cpkipnzhqggw-charles-5.2.4
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- charles (charles5)

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- charles (charles5)

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- charles (charles5)
