From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-librespot: 0.10.6 -> 0.10.8
Date: Fri, 27 Nov 2026 22:26:06 +0000
Message-ID: <594322.c7229324736@nixpkgs.nixlore.dev>
In-Reply-To: <594322@nixpkgs.nixlore.dev>
References: <594322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594322#issuecomment-7229324736
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127222606.GZu__k4qzAfIrG1fZql2bnvyVFcB4rlVPnEBK-hhKXM@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594322`
Commit: [`4fb65035616f4a92c37ce9f15448df91b1c0b42f`](https://github.com/NixOS/nixpkgs/commit/4fb65035616f4a92c37ce9f15448df91b1c0b42f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4fb65035616f4a92c37ce9f15448df91b1c0b42f..pull/594322/head))
Merge: [`b7fc2c347445a8789ca8083f561049946e36a2e2`](https://github.com/NixOS/nixpkgs/commit/b7fc2c347445a8789ca8083f561049946e36a2e2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46075807245/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p4sqf2q19pi338ljjvwwgdav7nnkmzh0-go-librespot-0.10.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0qx9m36qz8shsy3zx47xrvsxjri53hlz-go-librespot-0.10.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3dxv6pya0rylwzyn8fksp5vbng5qcgn8-go-librespot-0.10.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- go-librespot

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- go-librespot

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- go-librespot
