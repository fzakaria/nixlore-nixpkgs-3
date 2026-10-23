From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debianutils: 5.23.2 -> 5.25
Date: Fri, 23 Oct 2026 05:20:42 +0000
Message-ID: <557210.c6358024879@nixpkgs.nixlore.dev>
In-Reply-To: <557210@nixpkgs.nixlore.dev>
References: <557210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557210#issuecomment-6358024879
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023052042.2dAahIHJ9VJchf-62oVI3mn82K4Amy-DknFYGkjWR8Y@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557210`
Commit: [`edd1a746148f726eb686e880d2160dd327266045`](https://github.com/NixOS/nixpkgs/commit/edd1a746148f726eb686e880d2160dd327266045) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/edd1a746148f726eb686e880d2160dd327266045..pull/557210/head))
Merge: [`f8be015b7a61dbd5b18c2abe4b8e1b04fc3e48cb`](https://github.com/NixOS/nixpkgs/commit/f8be015b7a61dbd5b18c2abe4b8e1b04fc3e48cb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39904671892/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5a8snyfzycdx354jjwgwznd2sg6q5yfm-debianutils-5.24-man \
  /nix/store/lk3mcs70gvxjvhv0phimwc2l282f9bwb-debianutils-5.24 \
  /nix/store/x9lrlzb3wymc3bbc2fcl8lwl3m8xq0bw-ntfy-sh-2.31.0 \
  /nix/store/qkmvb19p5fxnwkmlbrxxzcz3my13pvan-timeshift-26.09.0 \
  /nix/store/xfjss7fph61anjyw9sk6ld52z5qhsl53-timeshift-26.09.0-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lm3jikn4adpal6x0bsibhq3wshiklv3f-ntfy-sh-2.31.0 \
  /nix/store/p94gwm1idhkv7lx8610wa99xaiq8kk1y-debianutils-5.24-man \
  /nix/store/mmfymgcgf8hgiqaw02kddi387q74klad-timeshift-26.09.0-man \
  /nix/store/cnn9n6cx87fcsl62s9w4gbrazr74s7rp-debianutils-5.24 \
  /nix/store/jh51a2dik0d0fcg54wp6mcaajzdnn0f2-timeshift-26.09.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/089l3468ml8nx3xk9k1fff02mx281zh5-debianutils-5.24-man \
  /nix/store/zayi72yvwqm6akiv8r0xr9ijy32fhink-debianutils-5.24 \
  /nix/store/j4lpm6xjg5m9188ayi242bjhbqjvg92x-ntfy-sh-2.31.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- debianutils
- ntfy-sh
- timeshift

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- debianutils
- ntfy-sh
- timeshift

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- debianutils
- ntfy-sh
