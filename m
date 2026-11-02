From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.huey: 2.6.0 -> 3.5.5
Date: Mon, 02 Nov 2026 11:41:46 +0000
Message-ID: <510813.c6576246914@nixpkgs.nixlore.dev>
In-Reply-To: <510813@nixpkgs.nixlore.dev>
References: <510813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510813#issuecomment-6576246914
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261102114146.YKN41ClIWN1UtPz_1LFDiAor0PJKmkNCG2yYyHQ9PUM@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 510813`
Commit: [`27fecd5f55b6fce47cd28048efdd2fc2a924c95b`](https://github.com/NixOS/nixpkgs/commit/27fecd5f55b6fce47cd28048efdd2fc2a924c95b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/27fecd5f55b6fce47cd28048efdd2fc2a924c95b..pull/510813/head))
Merge: [`6be65fe75333f459d2f28997ec4cbfc95c360a12`](https://github.com/NixOS/nixpkgs/commit/6be65fe75333f459d2f28997ec4cbfc95c360a12)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41427156848/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lv9x95ficlyk11lpxpsn2nds1k8kzdn7-linkding-1.47.0-dist \
  /nix/store/yh50dk9xzbq78ry4rrzbr7pq8ngjyhf6-linkding-1.47.0 \
  /nix/store/n0w57lrciwf6z65d691w5aiivba5bd5x-python3.13-mlflow-3.17.1-dist \
  /nix/store/j8pw1p7mfxkvhhqiaqw0pgrc2chcik5z-python3.14-huey-3.5.3-dist \
  /nix/store/klhqmghnhvqbv377r1jqs4zmmvzrkazs-python3.14-pdfding-1.14.1 \
  /nix/store/rr3ilmprg7n00r4g5pgksfvcqgrs8gmc-python3.13-mmengine-0.10.7 \
  /nix/store/dyz5jjf6xahj20jgffg0m9rb4asimsqq-python3.14-mlflow-3.17.1-dist \
  /nix/store/irpnp1nacfdgqm15l2jbn32znkrcwmfx-python3.13-huey-3.5.3-dist \
  /nix/store/g9fgyjw7hgfm30xqyz178yjbidc090r6-python3.14-mmengine-0.10.7 \
  /nix/store/4n75l627cyakfknjazhx77gzpp1pqzrw-python3.14-huey-3.5.3 \
  /nix/store/m1p56hknka15q40jznl5vk37q6447fww-python3.13-mlflow-3.17.1 \
  /nix/store/jyjmzwm94jas7khjilxj41qagdhv2g29-python3.14-mmengine-0.10.7-dist \
  /nix/store/m93rlvn7y4l2zk770p37rw4gk7qa24xh-python3.13-huey-3.5.3 \
  /nix/store/1zdv11qi1xcr4ay2ks9ffndmaparar5r-python3.14-mlflow-3.17.1 \
  /nix/store/aravpjh466qagyv732ykn5if3pgsm85f-python3.14-mlflow-3.17.1-dist \
  /nix/store/vq926ymadpav74j0r2dwyqqc0n1pawdi-python3.13-mmengine-0.10.7-dist \
  /nix/store/jlwcmxwnvlzzxyvz25wq4ysw9qdjf3cv-python3.14-pdfding-1.14.1-dist \
  /nix/store/b74vm93v1cp39ikspvpm8vmgq9j77xv6-python3.14-mlflow-3.17.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7f2qwzzpdjhv58asp6hdd8vsk9phqv2d-python3.14-mlflow-3.17.1-dist \
  /nix/store/vqjix1hbma139bpm944cw44961f8p3wc-python3.13-mmengine-0.10.7 \
  /nix/store/9wlck081mi6b8954piw35bksh0cp8xh7-python3.14-mmengine-0.10.7-dist \
  /nix/store/kc67az8s4gcv5dslmpg2j1xql9lgb4yz-python3.14-mlflow-3.17.1 \
  /nix/store/brn4zz6kwq14sx197g8kvpbyaczw7x4a-python3.14-mlflow-3.17.1 \
  /nix/store/fdyrzk21jh7xnyxf0vpik0rrz3xml3ak-linkding-1.47.0-dist \
  /nix/store/s900v3zsyyxvddz5wfp9vf507zajizcx-python3.14-pdfding-1.14.1-dist \
  /nix/store/2hk8hlqz0m5fzf91cngma06j1ci5whq7-python3.13-mmengine-0.10.7-dist \
  /nix/store/x8m7959czdhvg1lrv3zdg643dlbzppyd-python3.13-mlflow-3.17.1 \
  /nix/store/9lqz3bbwjs9bi8h16kw8syfygmpi1mqf-python3.14-pdfding-1.14.1 \
  /nix/store/i585lwg56pj4g0hhy06q7y3c1riq6jvz-python3.14-mmengine-0.10.7 \
  /nix/store/iysr3q2fl4lm6c81nvf618dvgalzmg61-python3.13-mlflow-3.17.1-dist \
  /nix/store/6zbx54m2q1zvnh704vp4jwpxpzcgi35w-linkding-1.47.0 \
  /nix/store/hgdg1fr0mvjsikqqp6czirqsyw7d5pxj-python3.13-huey-3.5.3 \
  /nix/store/ggd5zlsjhpdfzra448rb47armil86v4z-python3.14-huey-3.5.3 \
  /nix/store/8v9hkvr0fgwpz7pk6nzcmm5mcxzbkq4p-python3.14-huey-3.5.3-dist \
  /nix/store/14f9d5farrnpn2k508jrmnw1kn6izpf2-python3.14-mlflow-3.17.1-dist \
  /nix/store/1yrlh7y7sq3bx9pb4b5h2mxagz7076vp-python3.13-huey-3.5.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/18hsny384mhj58n5f34c1jhz79gn912g-python3.14-mmengine-0.10.7-dist \
  /nix/store/z4jy9cfaaj7k3fbph3pa2wp8i3pkx0mw-python3.13-mmengine-0.10.7-dist \
  /nix/store/shlmsg3frigmrmcia4pnhf8n12aaqya5-python3.13-mmengine-0.10.7 \
  /nix/store/f59rgm18wcm8lpsz6km10pxxvmibryy5-python3.14-huey-3.5.3-dist \
  /nix/store/xlm8pqi14kn6rhv2zjjyigpbqzvij5gj-python3.14-pdfding-1.14.1 \
  /nix/store/z3zj0mgdn3vrba61mlir3938r3wk8zbn-python3.13-mlflow-3.17.1-dist \
  /nix/store/rq10zmlv3wmwk2m6v8kfgl15niv574z3-python3.14-huey-3.5.3 \
  /nix/store/1gq15ngw4yfb19lwld20d0vzdwh1i8qc-python3.14-mlflow-3.17.1-dist \
  /nix/store/2am974x6q2lh0cvdp3n9p0fph6ivzwsi-python3.14-mlflow-3.17.1 \
  /nix/store/02abz8rldl7f0kc0qcf3x51b6b258f81-python3.13-huey-3.5.3-dist \
  /nix/store/288brz5l8zpczqs4h2zix5rfi76ygllw-python3.14-pdfding-1.14.1-dist \
  /nix/store/m25kw8nadklxbqaa73xmix8l7ksjnwb6-python3.13-mlflow-3.17.1 \
  /nix/store/dgdrh47rsckajv7ajslpxv5z2nq9llky-python3.14-mlflow-3.17.1-dist \
  /nix/store/z9592apvvkgkjxin94iv1ach6vf94hf6-python3.14-mmengine-0.10.7 \
  /nix/store/jzl5gm6rw3iwafh3sl6blm7fc09kgbr0-python3.14-mlflow-3.17.1 \
  /nix/store/43ymkdf86423wi52fljjg2y5yvfdrv23-linkding-1.47.0-dist \
  /nix/store/q4gf0mk7gid8yxhsq8mrk2cr659ijv9k-linkding-1.47.0 \
  /nix/store/1mkqn9yaz4l86nd7diii8b3f1jgl32n4-python3.13-huey-3.5.3
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.mmcv
- python314Packages.mmcv

  :white_check_mark: 9 packages built:

- linkding
- python313Packages.huey
- pdfding
- python313Packages.mlflow
- mlflow-server
- python314Packages.huey
- python314Packages.mlflow
- python313Packages.mmengine
- python314Packages.mmengine

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.mmcv
- python314Packages.mmcv

  :white_check_mark: 9 packages built:

- linkding
- python313Packages.huey
- pdfding
- mlflow-server
- python313Packages.mlflow
- python314Packages.huey
- python314Packages.mlflow
- python313Packages.mmengine
- python314Packages.mmengine

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.mmcv
- python314Packages.mmcv

  :white_check_mark: 9 packages built:

- linkding
- mlflow-server
- pdfding
- python313Packages.huey
- python313Packages.mlflow
- python313Packages.mmengine
- python314Packages.huey
- python314Packages.mlflow
- python314Packages.mmengine
