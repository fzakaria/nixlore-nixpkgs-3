From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubeone: 1.15.0 -> 1.15.2
Date: Fri, 27 Nov 2026 04:54:12 +0000
Message-ID: <593775.c7210186818@nixpkgs.nixlore.dev>
In-Reply-To: <593775@nixpkgs.nixlore.dev>
References: <593775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593775#issuecomment-7210186818
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127045412.bHqpQUm6PDTkBg1NG5BGQch-_2FXeN6ETShT-C-S96w@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593775`
Commit: [`5506e6ec78f10aee22fed7f02d21bbc8388df52e`](https://github.com/NixOS/nixpkgs/commit/5506e6ec78f10aee22fed7f02d21bbc8388df52e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5506e6ec78f10aee22fed7f02d21bbc8388df52e..pull/593775/head))
Merge: [`6ce8ba69ab6bc9e8b5ca31f52998a3e34e371528`](https://github.com/NixOS/nixpkgs/commit/6ce8ba69ab6bc9e8b5ca31f52998a3e34e371528)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45940125509/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vp1b2csasqh78yzwcfvaggyjckzcqn4f-kubeone-1.15.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qp4zv6q35wn15qr3cdy7h838p3w9kwgx-kubeone-1.15.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kubeone

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kubeone

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kubeone
