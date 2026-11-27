From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-polaris: 10.2.6 -> 10.2.8
Date: Fri, 27 Nov 2026 05:57:33 +0000
Message-ID: <593392.c7211091961@nixpkgs.nixlore.dev>
In-Reply-To: <593392@nixpkgs.nixlore.dev>
References: <593392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593392#issuecomment-7211091961
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127055733.vYQlHKyZgf5UJz9wDzgYuKlKxNSbCfM7RZr7-Eeb4DA@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593392`
Commit: [`e42f1fb7dafb51c2744e71e35cf1bb7e3de407df`](https://github.com/NixOS/nixpkgs/commit/e42f1fb7dafb51c2744e71e35cf1bb7e3de407df) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e42f1fb7dafb51c2744e71e35cf1bb7e3de407df..pull/593392/head))
Merge: [`05bb39aa30201c1613c21cccafe56ccbc33f6deb`](https://github.com/NixOS/nixpkgs/commit/05bb39aa30201c1613c21cccafe56ccbc33f6deb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45947934370/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z8swjcy24gz5yjaffnw2bzlplyjn5jxg-kubernetes-polaris-10.2.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/px340nhvrgn0p0d7dab8335w2hlxazf7-kubernetes-polaris-10.2.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q4v962s7vkkalssf8nv2l3bzb68lcs38-kubernetes-polaris-10.2.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kubernetes-polaris

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kubernetes-polaris

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kubernetes-polaris
