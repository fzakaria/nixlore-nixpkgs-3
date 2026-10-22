From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stunnel: 5.80 -> 5.83
Date: Thu, 22 Oct 2026 11:38:43 +0000
Message-ID: <564801.c6339815713@nixpkgs.nixlore.dev>
In-Reply-To: <564801@nixpkgs.nixlore.dev>
References: <564801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564801#issuecomment-6339815713
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022113843.gkYPZ_ZOcIK9axQ8STSkn0X_Ldq_p3JnMIg9KRLtKGg@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 564801`
Commit: [`9bda7ebb6c3a0a3b29aa9c94c0c2c42f53e17a9a`](https://github.com/NixOS/nixpkgs/commit/9bda7ebb6c3a0a3b29aa9c94c0c2c42f53e17a9a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9bda7ebb6c3a0a3b29aa9c94c0c2c42f53e17a9a..pull/564801/head))
Merge: [`da83e3f377eff8c39b206c44a4186f88d8741fa0`](https://github.com/NixOS/nixpkgs/commit/da83e3f377eff8c39b206c44a4186f88d8741fa0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39770692030/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wkbimvkyngdgvwnryyqw34w8qqsf3pzi-stunnel-5.82 \
  /nix/store/7c3a7khksn0ypg1qci455y7xwz2jydc3-stunnel-5.82-doc \
  /nix/store/vq6ddrqylslb3jqrpawfh3yqskdfxlab-stunnel-5.82-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3ilzdai3043s7m23lylnn2pymmgchrv8-stunnel-5.82-doc \
  /nix/store/1q632vl7a1wad01s51wyb9k53vz5c65v-stunnel-5.82 \
  /nix/store/5jw519csj4m02fzh69zvff6vf68k6lzq-stunnel-5.82-man
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n2arqxlb179xbwqrcswqmsns1ih23y1c-stunnel-5.82-man \
  /nix/store/ca1bhs2zjmnz0mg76gcljy5fj0g93kq0-stunnel-5.82-doc \
  /nix/store/vf0im9jy82vaivn6ddqb1z481zr71rqx-stunnel-5.82
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- eddie

  :white_check_mark: 1 package built:

- stunnel

---
### `aarch64-linux`

  :x: 1 package failed to build:

- eddie

  :white_check_mark: 1 package built:

- stunnel

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- stunnel
