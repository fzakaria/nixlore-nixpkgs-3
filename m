From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runn: 1.11.1 -> 1.12.0
Date: Fri, 27 Nov 2026 04:19:15 +0000
Message-ID: <593845.c7209702716@nixpkgs.nixlore.dev>
In-Reply-To: <593845@nixpkgs.nixlore.dev>
References: <593845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593845#issuecomment-7209702716
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127041915.zXKylkCO6eNaZagBum9ZP2yfJ5Otdd1lY9zuLfSU9xk@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593845`
Commit: [`e8bbabba7c2b48ea3fa0341221798841e6c1160c`](https://github.com/NixOS/nixpkgs/commit/e8bbabba7c2b48ea3fa0341221798841e6c1160c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e8bbabba7c2b48ea3fa0341221798841e6c1160c..pull/593845/head))
Merge: [`c0c5ab29dc136394956378059d34ed5c27addcc1`](https://github.com/NixOS/nixpkgs/commit/c0c5ab29dc136394956378059d34ed5c27addcc1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45938329832/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sfanqmw9zha970ck9qrb56y78cskwf72-runn-1.11.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/az3yr2fq899fxi79d153ja7g2mx0ls83-runn-1.11.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/458lxms2mhhf6nn7q6affcs1m0p3q5dr-runn-1.11.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- runn

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- runn

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- runn
