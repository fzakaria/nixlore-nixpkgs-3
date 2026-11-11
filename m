From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apk-tools: 3.0.5 -> 3.0.13
Date: Wed, 11 Nov 2026 14:59:41 +0000
Message-ID: <509561.c6799239332@nixpkgs.nixlore.dev>
In-Reply-To: <509561@nixpkgs.nixlore.dev>
References: <509561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509561#issuecomment-6799239332
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261111145941.nHCsh6sYIcEGDy41AwRjvz0AfpCVofszg0w2SDofg30@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 509561`
Commit: [`9d1a9b72cd37001eadb2135530aae62d8a82b442`](https://github.com/NixOS/nixpkgs/commit/9d1a9b72cd37001eadb2135530aae62d8a82b442) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9d1a9b72cd37001eadb2135530aae62d8a82b442..pull/509561/head))
Merge: [`88c32efc747c6c284fcce295e7125c01c5d0fd91`](https://github.com/NixOS/nixpkgs/commit/88c32efc747c6c284fcce295e7125c01c5d0fd91)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43042780862/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0s4fjq323bkyzpm9knpvkfqhlxyy226z-alpine-make-rootfs-0.8.1 \
  /nix/store/gj4jjyp8xp0bzk3ihmzmjf1my3aig372-apk-tools-3.0.9 \
  /nix/store/hda1y9al1d1qyankpp1larcxps480gx0-alpine-make-vm-image-0.13.4 \
  /nix/store/yvy12m4xrms6m40jm9jr8w09vdnnrqvh-abuild-3.17.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kf83wf4r5w2m5q7yp0xpy2lclqy8y9j8-apk-tools-3.0.9 \
  /nix/store/92jvcvdxp7jp786pizma7gszp3jfnrx5-alpine-make-vm-image-0.13.4 \
  /nix/store/d6qgvjjd7c8iy23hxswy904q24l3iwy9-abuild-3.17.0 \
  /nix/store/civhwicpj1nr86vs39760pfsk971xl2p-alpine-make-rootfs-0.8.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bwqvxcwignfqvi3wir207ihnw4ny7adm-apk-tools-3.0.9
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- abuild
- apk-tools
- alpine-make-rootfs
- alpine-make-vm-image

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- abuild
- apk-tools
- alpine-make-rootfs
- alpine-make-vm-image

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- apk-tools
