From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.reditorsupport.r: 3.2.0 -> 3.6.0
Date: Fri, 30 Oct 2026 06:52:42 +0000
Message-ID: <580244.c6516835371@nixpkgs.nixlore.dev>
In-Reply-To: <580244@nixpkgs.nixlore.dev>
References: <580244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580244#issuecomment-6516835371
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030065242.Pl_enY8DzgXGnswRTJ5p3iot2jEiTAPmH5E4JT3UuQU@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580244`
Commit: [`7fdf248fd6b06c6a0bf2eac715e23251aa48e04a`](https://github.com/NixOS/nixpkgs/commit/7fdf248fd6b06c6a0bf2eac715e23251aa48e04a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7fdf248fd6b06c6a0bf2eac715e23251aa48e04a..pull/580244/head))
Merge: [`554f16e75e490fc46aae650bca911bdb601e5a1c`](https://github.com/NixOS/nixpkgs/commit/554f16e75e490fc46aae650bca911bdb601e5a1c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41016013444/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/piyspnr8nz2swm8zgl9yddpv1kb2yc94-vscode-extension-reditorsupport-r-3.2.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7j124b3hs3jcsr8702rnhykxg75p0znn-vscode-extension-reditorsupport-r-3.2.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q133kyc8mvc3rkwi3m3kmg5dwrwxsbif-vscode-extension-reditorsupport-r-3.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.reditorsupport.r

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.reditorsupport.r

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.reditorsupport.r
