From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gh-pr-todo: init at 0.4.0
Date: Tue, 14 Apr 2026 20:45:49 +0000
Message-ID: <504436.c4247031849@nixpkgs.nixlore.dev>
In-Reply-To: <504436@nixpkgs.nixlore.dev>
References: <504436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504436#issuecomment-4247031849
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260414204549.UxdRBwsSQ_KB-kItCmFm2J9RGS74Au-oEQq-hcAU4HY@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504436`
Commit: [`de21680cc007605b0bf7b7291d0a17ba7bac2714`](https://github.com/NixOS/nixpkgs/commit/de21680cc007605b0bf7b7291d0a17ba7bac2714) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/de21680cc007605b0bf7b7291d0a17ba7bac2714..pull/504436/head))
Merge: [`efd7d3dfc385199ce01938f104de4323f8ef266a`](https://github.com/NixOS/nixpkgs/commit/efd7d3dfc385199ce01938f104de4323f8ef266a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/24421807579

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504436-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/drsi3c9k3fmw0v69l8xmq5pnkskahxvd-gh-pr-todo-0.4.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504436-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rap58vp6w7nx55wf94b1hhpmnjl93h7q-gh-pr-todo-0.4.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504436-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5a8bp68f7l55n9abp8cq67788qsbrnwm-gh-pr-todo-0.4.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504436-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9rcy203g5vxxcpv6dcji6zc8zs8a89f3-gh-pr-todo-0.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gh-pr-todo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gh-pr-todo

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gh-pr-todo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gh-pr-todo
