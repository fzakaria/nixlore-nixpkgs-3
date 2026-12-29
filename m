From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch-unwrapped: 2.72.0 -> 2.73.1
Date: Tue, 29 Dec 2026 21:34:26 +0000
Message-ID: <609089.c8200601235@nixpkgs.nixlore.dev>
In-Reply-To: <609089@nixpkgs.nixlore.dev>
References: <609089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609089#issuecomment-8200601235
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a2da94d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a2da94da4de1338491f728635a0cbdd09f515f24))

Command: `nixpkgs-review pr 609089 --tests`
Commit: [`68bf7d0d7cf1141b927b83ee492a3f634c1f89d2`](https://github.com/NixOS/nixpkgs/commit/68bf7d0d7cf1141b927b83ee492a3f634c1f89d2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/68bf7d0d7cf1141b927b83ee492a3f634c1f89d2..pull/609089/head))
Merge: [`31ebbf5e6f8a7bfe67991f5e0f48f0e58e8099e9`](https://github.com/NixOS/nixpkgs/commit/31ebbf5e6f8a7bfe67991f5e0f48f0e58e8099e9)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/52617781621/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2n5vln3pkiiqj9mzw180zizgldjzqm2r-fastfetch-unwrapped-2.73.1-man \
  /nix/store/myad95kzbcmq3c5a286n3l7j2yazqlcb-durdraw-0.31.1-dist \
  /nix/store/w9hpkaikg4gmacbv775z2c4xxkjvzzd6-fastfetch-2.73.1 \
  /nix/store/hrmmadwvn1nhf0s2knr10q1bf0rc4bxy-fastfetch-unwrapped-2.73.1 \
  /nix/store/99rf5ykf249ib4qs7h6ad75iyp2rdj3r-fetch-3.0.0 \
  /nix/store/2b5rcirrhjapnajlg1279b4dpk8d4r78-durdraw-0.31.1 \
  /nix/store/2n5vln3pkiiqj9mzw180zizgldjzqm2r-fastfetch-unwrapped-2.73.1-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6g6kbmgbblzb9918gmhqdgvggah1hv2q-durdraw-0.31.1 \
  /nix/store/kj4n0zq9zkjbva8qbmsk6xj963gb0q5l-fastfetch-2.73.1 \
  /nix/store/lfy787425mlhkfzmf9lpxqzymf8ysnmw-fastfetch-unwrapped-2.73.1-man \
  /nix/store/hnyj665bnvgzq784n5z404d0riqiv5h0-fastfetch-unwrapped-2.73.1 \
  /nix/store/0vdxdkc0spl08a6vwsb9xjpfqzhjrppb-fetch-3.0.0 \
  /nix/store/lfy787425mlhkfzmf9lpxqzymf8ysnmw-fastfetch-unwrapped-2.73.1-man \
  /nix/store/rfv4a379917vmypjqk5k1m3iwrw7y96n-durdraw-0.31.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2q2aviz5p09wyb5lrrkjvp6p57w6xbvq-fastfetch-unwrapped-2.73.1-man \
  /nix/store/2q2aviz5p09wyb5lrrkjvp6p57w6xbvq-fastfetch-unwrapped-2.73.1-man \
  /nix/store/qbigc5b3lcjsgqjbbplrmg2qlr0d21ky-fastfetch-2.73.1 \
  /nix/store/lff07jq6v8q4a7f5rmabqbymjhvxrqlr-durdraw-0.31.1-dist \
  /nix/store/adakzb2lninrmc4zlzsx6ignp05sq6n6-fetch-3.0.0 \
  /nix/store/x9zc1kwlxi6r0si05rkcgp4xvw80ybmw-durdraw-0.31.1 \
  /nix/store/aiha698fxr6z4qs29szw4ws43ni7kal8-fastfetch-unwrapped-2.73.1
```
---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- fastfetch-unwrapped
- fastfetch
- fetch
- durdraw

---
### `aarch64-linux`
:white_check_mark: 4 packages built:

- fastfetch-unwrapped
- fastfetch
- fetch
- durdraw

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- durdraw
- fastfetch
- fastfetch-unwrapped
- fetch
