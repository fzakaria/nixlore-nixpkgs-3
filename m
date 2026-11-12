From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sabctools: 9.7.2 -> 10.5.0
Date: Thu, 12 Nov 2026 15:51:00 +0000
Message-ID: <587095.c6828446768@nixpkgs.nixlore.dev>
In-Reply-To: <587095@nixpkgs.nixlore.dev>
References: <587095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587095#issuecomment-6828446768
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112155100.7StqZnH6Yf05loSuLH1AWUV7RywE2-P37haHbpWLm5U@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587095`
Commit: [`725c6d53e243e8ad6fa660a4ecbf01e9e0f2a953`](https://github.com/NixOS/nixpkgs/commit/725c6d53e243e8ad6fa660a4ecbf01e9e0f2a953) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/725c6d53e243e8ad6fa660a4ecbf01e9e0f2a953..pull/587095/head))
Merge: [`aba99ec66ac7d114e7d35000619cbff9e32fb0d9`](https://github.com/NixOS/nixpkgs/commit/aba99ec66ac7d114e7d35000619cbff9e32fb0d9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43247443323/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/841a3f8bhla785d05d17rnslrpkib79p-python3.13-sabctools-10.0.0-dist \
  /nix/store/2xjr5bwspghw3kav6l624ly3nnm4646r-python3.13-sabctools-10.0.0 \
  /nix/store/xjs8d33qpsz3jp3igp9abqv64di0y40f-python3.14-sabctools-10.0.0 \
  /nix/store/5a2v10cs5sm3kaymz7gs232wjvgf1lmb-python3.14-sabctools-10.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f4gmcgmqh36n0s519naqz4cxzg3apdrf-python3.13-sabctools-10.0.0-dist \
  /nix/store/7bjrx6zqw0fzh8vp9qf26d4b6jnnfnb0-python3.13-sabctools-10.0.0 \
  /nix/store/djvvl84zyy9gqcv9a61k1j9zvnfvirnr-python3.14-sabctools-10.0.0 \
  /nix/store/a702xsnfn6y29bxgbhqjk2ys2jvv5awh-python3.14-sabctools-10.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/03s656313pl654kdv46m3kyrdigj4394-python3.14-sabctools-10.0.0 \
  /nix/store/kh8yx18c453d2nf9rwm25fsks9qkwv10-python3.13-sabctools-10.0.0-dist \
  /nix/store/323x8l27zv0h886ad7n973zfkd3vi0w0-python3.14-sabctools-10.0.0-dist \
  /nix/store/dnj48w5js30yazbz0pq7dwgn89wv3p42-python3.13-sabctools-10.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.sabctools
- python313Packages.sabctools

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.sabctools
- python314Packages.sabctools

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.sabctools
- python314Packages.sabctools
