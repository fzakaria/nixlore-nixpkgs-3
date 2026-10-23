From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleek-todo: 2.0.28 -> 2.3.0
Date: Fri, 23 Oct 2026 12:44:58 +0000
Message-ID: <551021.c6365177477@nixpkgs.nixlore.dev>
In-Reply-To: <551021@nixpkgs.nixlore.dev>
References: <551021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551021#issuecomment-6365177477
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023124458.0QsOpRzehxZqSwplIIZmE_i994Voia0cUIQYwfnGNj8@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 551021`
Commit: [`d0b1d0f9d913bce6dbb196111083d6c4ee14b0d1`](https://github.com/NixOS/nixpkgs/commit/d0b1d0f9d913bce6dbb196111083d6c4ee14b0d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d0b1d0f9d913bce6dbb196111083d6c4ee14b0d1..pull/551021/head))
Merge: [`a5d069e795ae40eaa74ef955b3706fc19300d0ee`](https://github.com/NixOS/nixpkgs/commit/a5d069e795ae40eaa74ef955b3706fc19300d0ee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39955095477/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kliy4bhl0lchyyp485rr6zjv2vc0fl3z-sleek-todo-2.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sleek-todo

---
### `aarch64-linux`

  :x: 1 package failed to build:

- sleek-todo

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- sleek-todo
