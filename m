From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.odfdo: 3.27.3 -> 3.28.1
Date: Sun, 29 Nov 2026 00:34:58 +0000
Message-ID: <594693.c7248212183@nixpkgs.nixlore.dev>
In-Reply-To: <594693@nixpkgs.nixlore.dev>
References: <594693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594693#issuecomment-7248212183
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129003458.uHiPJFZEAwodrq4YtnHVSA3GXkpAoYDFRDKZN1po-Xc@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594693`
Commit: [`ab8f73258ff84b8a7f70ccfb9dbcd22ebe02184d`](https://github.com/NixOS/nixpkgs/commit/ab8f73258ff84b8a7f70ccfb9dbcd22ebe02184d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ab8f73258ff84b8a7f70ccfb9dbcd22ebe02184d..pull/594693/head))
Merge: [`59e9801902cd1c693c39582881008ad1c9e93733`](https://github.com/NixOS/nixpkgs/commit/59e9801902cd1c693c39582881008ad1c9e93733)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46205106265/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/25v5j26xr5sm72yckh3511qs9zqqx0xr-python3.14-odfdo-3.27.4-dist \
  /nix/store/28p423ns4p2mw79qyh0miqb5k3mqphwl-python3.13-odsgenerator-1.18.0 \
  /nix/store/40sj67kvkqbis3n3d3yxq962bda1j6kb-python3.14-odsgenerator-1.18.0-dist \
  /nix/store/sjqmyb98vb6g4z579v08zbwp7i06f8x7-python3.13-odfdo-3.27.4 \
  /nix/store/1194sqzlxrjdpbd6vcsfry4ig9mn1yy6-python3.13-odsparsator-1.17.0-dist \
  /nix/store/w804hjb3qsmhm18cv5ph0qd6mliplg6a-python3.13-odsparsator-1.17.0 \
  /nix/store/18s5sn3v0hw559wmhig7zlrds1a21chj-python3.14-docling-serve-1.38.2 \
  /nix/store/8ca4jlv1xlhhkfahkfkymly7w72mld6f-python3.14-odfdo-3.27.4 \
  /nix/store/daiycvkhxpv53yjrqana1jgqrr7h5d6n-python3.13-odfdo-3.27.4-dist \
  /nix/store/nfgkk28786caw8shy4d5m395q7r9g4k3-python3.14-odsparsator-1.17.0 \
  /nix/store/fikkfh7d4r8afcnrjm9g0j3w2fz51c5b-python3.13-docling-serve-1.38.2 \
  /nix/store/fwac24wkn7csj0kj2xlflvh0gz4zdpxg-python3.14-odsparsator-1.17.0-dist \
  /nix/store/j16i8h66x3q1988prjazxf1ajpnyqkzx-python3.14-docling-serve-1.38.2-dist \
  /nix/store/6ixzpx9dr4wbhpwly1p9swwxd2ln22lz-python3.14-docling-serve-1.38.2-dist \
  /nix/store/pxz3nhhqqbrmn8b5xdxs7wsdgxiqnxzw-python3.13-docling-serve-1.38.2-dist \
  /nix/store/i56yx54pz7bvly5wbw02n4469vdh6rr6-python3.14-docling-serve-1.38.2 \
  /nix/store/d5cqgn8kaazrhvz6b07kd2vir0ia9snq-python3.14-odsgenerator-1.18.0 \
  /nix/store/r9iq5zhcpnsbflj9n7qxns3525vkyq6y-python3.13-odsgenerator-1.18.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s65r3xlkv76qpql9sn7nnscs7zgdcfnw-python3.14-docling-serve-1.38.2 \
  /nix/store/xbhdp3y8d0ydzjc9a05c7nxw1qpas3wx-python3.14-docling-serve-1.38.2-dist \
  /nix/store/k2wxnl7sl4dfgs8s97ccalq6awcihk7p-python3.13-odsgenerator-1.18.0-dist \
  /nix/store/xfgd1bbd882vwp3a9amk18s20vnxm6d6-python3.14-odsgenerator-1.18.0 \
  /nix/store/b9711hqf2mvgwwrqyvpzxc9ks6j6ijn6-python3.14-odsparsator-1.17.0-dist \
  /nix/store/4wcyv6i508874lj8gk3dc53vg6rz5a2g-python3.14-docling-serve-1.38.2-dist \
  /nix/store/73lq91nrrq27ncwg2a785kgrbw4d8rnx-python3.13-odsgenerator-1.18.0 \
  /nix/store/rnljhp3jcchqa13g686m2vgcpf34d6sw-python3.14-odsgenerator-1.18.0-dist \
  /nix/store/wys210c23c45ym9yiyyjcqvymzjhpirw-python3.14-odfdo-3.27.4-dist \
  /nix/store/7z4mjxbr1cfg3w9p3wb25jf0wvpgiici-python3.13-odsparsator-1.17.0 \
  /nix/store/qfrbmz7mr9f0h70jqc8wyk6vaz16qzn5-python3.13-odsparsator-1.17.0-dist \
  /nix/store/78wgkgv08nvf5k60c45lni7c68xrlp78-python3.13-odfdo-3.27.4-dist \
  /nix/store/1nznbanz9fz9nh7fzv2dq2zg3i3wd94f-python3.14-docling-serve-1.38.2 \
  /nix/store/hs2hxzs85a7jbzy379m8yiy23gzhq8dj-python3.14-odfdo-3.27.4 \
  /nix/store/7aidm6jkh36kvgxsjq0akmpyy40ld7rw-python3.13-odfdo-3.27.4 \
  /nix/store/9y0018ypjv9fy9r3xz08c9s9m3wg9n2h-python3.14-odsparsator-1.17.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g29wyhf3n6labr8r5jwzbqr922yaispy-python3.13-odsparsator-1.17.0-dist \
  /nix/store/zmdi4iwr883s9m7q0p7ggkf6bi7kzfkw-python3.13-odfdo-3.27.4 \
  /nix/store/pyz793ga13jc2d85f2263v72h7adnvjc-python3.14-odsgenerator-1.18.0-dist \
  /nix/store/cx2znwkxk69ampmqkrrw94agygpngkkz-python3.13-odsgenerator-1.18.0 \
  /nix/store/ddrmmpifc445y8lq62gy5jvx20s85wdj-python3.14-odsparsator-1.17.0-dist \
  /nix/store/2a597w862nivqxic6mhm07f0ivxnzf6y-python3.13-odfdo-3.27.4-dist \
  /nix/store/h6r3lj1lx2cp4ydmrhxgz3wqf8iw8lnh-python3.13-odsgenerator-1.18.0-dist \
  /nix/store/k3rqil4qqsn6zs0b7vfclzmy21g62v5n-python3.14-odfdo-3.27.4 \
  /nix/store/5bv28v7219g61v3xlk6rsj4m85h55jdx-python3.13-odsparsator-1.17.0 \
  /nix/store/y02d0qqpj2qj4md8mqggj618j8viv9v5-python3.14-odfdo-3.27.4-dist \
  /nix/store/z8snb484qp0cyhjf7r9g3w5f3j0d79xf-python3.14-odsparsator-1.17.0 \
  /nix/store/cd296xfwgd4r0xcn58i81mg3p4dfcsky-python3.14-odsgenerator-1.18.0
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- python313Packages.odfdo
- python313Packages.odsgenerator
- python313Packages.odsparsator
- python314Packages.docling-serve
- python314Packages.odfdo
- python314Packages.odsgenerator
- python314Packages.odsparsator
- python313Packages.docling-serve
- docling-serve

---
### `aarch64-linux`

  :x: 1 package failed to build:

- python313Packages.docling-serve

  :white_check_mark: 8 packages built:

- python313Packages.odfdo
- python313Packages.odsgenerator
- python313Packages.odsparsator
- docling-serve
- python314Packages.odfdo
- python314Packages.odsgenerator
- python314Packages.odsparsator
- python314Packages.docling-serve

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- python313Packages.odfdo
- python313Packages.odsgenerator
- python313Packages.odsparsator
- python314Packages.odfdo
- python314Packages.odsgenerator
- python314Packages.odsparsator
