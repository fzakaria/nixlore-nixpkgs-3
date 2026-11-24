From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-php-only: 0.25.1-unstable-2026-10-06 -> 0.26.0-unstable-2026-12-23
Date: Tue, 24 Nov 2026 05:34:27 +0000
Message-ID: <592307.c7123074393@nixpkgs.nixlore.dev>
In-Reply-To: <592307@nixpkgs.nixlore.dev>
References: <592307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592307#issuecomment-7123074393
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124053427.B59H_wesKa7ojrNliELjT10nQslu2GdrLNMKeeOuR9o@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592307`
Commit: [`8ab506787c33e9a47eba6475f64633e6028f2ab7`](https://github.com/NixOS/nixpkgs/commit/8ab506787c33e9a47eba6475f64633e6028f2ab7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8ab506787c33e9a47eba6475f64633e6028f2ab7..pull/592307/head))
Merge: [`5246041d7938f71d417b24d420ffd62b61bac39d`](https://github.com/NixOS/nixpkgs/commit/5246041d7938f71d417b24d420ffd62b61bac39d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45332339052/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p87irvq2rpkk88v5ylwiajp427dkw85v-tree-sitter-php-only-0.25.2-unstable-2026-11-19 \
  /nix/store/b5q0wdfsym866cvr80n5yiaxm7c6h930-steelix-0-unstable-2026-10-22 \
  /nix/store/9dpzvyzlc399hy53bp3k2bxwc10yn586-evil-helix-20250915 \
  /nix/store/brpljaylkjfjb54nag65cj2246avbl57-diffsitter-0.8.4 \
  /nix/store/lh5pg11r8i2l5brm58ar7xnixrdaaj3b-helix-25.07.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d93h4sq3ck9byqh660nnlzxbag7n4gk4-tree-sitter-php-only-0.25.2-unstable-2026-11-19 \
  /nix/store/6qyizdkyh59k1xsrlk44028hvvy8jf9r-helix-25.07.1 \
  /nix/store/m1sw3m3a5b2jwp2wbx06nwa6b2x7rbnz-evil-helix-20250915 \
  /nix/store/ax2g41xh9xx0vjp9r25l96ig2rq4kk6x-steelix-0-unstable-2026-10-22 \
  /nix/store/ipibzvny2ck1486lkvflhcb1l87zla6v-diffsitter-0.8.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qp3ab9cvqfpmp6fzb1np44k8dn9s96a4-tree-sitter-php-only-0.25.2-unstable-2026-11-19 \
  /nix/store/syxv2j53qfrgk230ghvsbw2bmc7las8x-helix-25.07.1 \
  /nix/store/ys53d4v46y7sxjxv53lsh1fy71xz4ssq-steelix-0-unstable-2026-10-22 \
  /nix/store/wsvl2nhzzgsma9pxb0w4q05kg11qanlz-evil-helix-20250915 \
  /nix/store/7gnb5k62l77j7qj81171m7z1313rk8ii-diffsitter-0.8.4
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- evil-helix
- helix
- tree-sitter-grammars.tree-sitter-php-only
- steelix
- diffsitter

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- evil-helix
- helix
- tree-sitter-grammars.tree-sitter-php-only
- diffsitter
- steelix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- diffsitter
- evil-helix
- helix
- steelix
- tree-sitter-grammars.tree-sitter-php-only
