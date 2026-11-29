From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-import-export: 4.4.5 -> 4.4.8
Date: Sun, 29 Nov 2026 07:18:07 +0000
Message-ID: <594788.c7252387977@nixpkgs.nixlore.dev>
In-Reply-To: <594788@nixpkgs.nixlore.dev>
References: <594788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594788#issuecomment-7252387977
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129071807.TlDasjuhS7830-KKMrOBUq9_bMsFM-DsR0PLuylhNxA@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594788`
Commit: [`3aa069a494917aef2c6b8cfa0825c00b4eb68ac3`](https://github.com/NixOS/nixpkgs/commit/3aa069a494917aef2c6b8cfa0825c00b4eb68ac3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3aa069a494917aef2c6b8cfa0825c00b4eb68ac3..pull/594788/head))
Merge: [`f553104839db8b5cd0a5edc16d5c9539864a4a03`](https://github.com/NixOS/nixpkgs/commit/f553104839db8b5cd0a5edc16d5c9539864a4a03)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46235177997/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0r47vbkwycslxvnhl8rj87c7sqpkhs8f-python3.14-django-import-export-4.4.6 \
  /nix/store/kkpn44yvpf7i033hmd1amzd0ckva95cy-python3.14-django-import-export-4.4.6-dist \
  /nix/store/z80bxjaimbgh3diqcjhdar94qyh26zwf-glitchtip-7.0.0 \
  /nix/store/623hmglr8xq2jjq8wigyz0c8m6sg31s5-inventree-1.7.2-dist \
  /nix/store/7jh2m09ny2n8m039z94j0281g1sfm486-python3.13-django-import-export-4.4.6-dist \
  /nix/store/cwrl1gdv7vrg444j0bvm4k484d382zgq-python3.13-django-import-export-4.4.6 \
  /nix/store/gh5f09w4kg1ph9l60jfwsy0g452iqp97-inventree-1.7.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/01865w62rzgkg09z9mw5rrbinjywlrpa-python3.14-django-import-export-4.4.6-dist \
  /nix/store/9pj3p2pklyyk4gq1s8vb28cywxrxslm9-glitchtip-7.0.0 \
  /nix/store/pngq2c4ck10bz2i77bjcy972qgmicy4s-python3.14-django-import-export-4.4.6 \
  /nix/store/1a3ixc9ssvfxnwyb5ihwm7gs1s40mna9-python3.13-django-import-export-4.4.6 \
  /nix/store/c8jywfkfj5d9sv728kbnm1ks7z0mymdw-inventree-1.7.2-dist \
  /nix/store/68gwmc1z7yxkickc24x422ixsxa5rhcp-inventree-1.7.2 \
  /nix/store/7ym4fdsddg80796xsnqw08qzpd2nrxxy-python3.13-django-import-export-4.4.6-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0fnq7f6dhkqa6qp5i9yh9y0l5qhk0h3r-python3.13-django-import-export-4.4.6-dist \
  /nix/store/979s90ics85ilvzc411bsw3199rval9p-python3.14-django-import-export-4.4.6 \
  /nix/store/vayhjkprn4jsx76pxc8vkyn1czrc8za3-python3.13-django-import-export-4.4.6 \
  /nix/store/c9zzys28hxi4qqpcwlfn0h849yihyqcv-python3.14-django-import-export-4.4.6-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.django-import-export
- python314Packages.django-import-export
- glitchtip
- inventree

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.django-import-export
- python314Packages.django-import-export
- glitchtip
- inventree

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.django-import-export
- python314Packages.django-import-export
