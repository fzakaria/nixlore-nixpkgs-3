From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lmdb: 2.3.0 -> 3.1.0
Date: Tue, 20 Oct 2026 13:24:54 +0000
Message-ID: <573689.c6291911406@nixpkgs.nixlore.dev>
In-Reply-To: <573689@nixpkgs.nixlore.dev>
References: <573689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573689#issuecomment-6291911406
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261020132454.O4jPeL81IWdUGTolNn0HojLpnjLRPLohqFPIdZgNUrE@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573689`
Commit: [`9696d2a88bd30a8299273c74efd70ed3de85cbe0`](https://github.com/NixOS/nixpkgs/commit/9696d2a88bd30a8299273c74efd70ed3de85cbe0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9696d2a88bd30a8299273c74efd70ed3de85cbe0..pull/573689/head))
Merge: [`27dbf5ae512eb1ee575cade8ea925ef9d3924154`](https://github.com/NixOS/nixpkgs/commit/27dbf5ae512eb1ee575cade8ea925ef9d3924154)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39416303808/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xagfil7v5mdv0pnc3vxqsll6zfmkl18h-python3.13-open-clip-torch-3.3.0-dist \
  /nix/store/bxppaipqa62ggvqaa3491067a94gw8fj-python3.14-webdataset-1.0.2-dist \
  /nix/store/xz3kigs595yn18gpny1356nhc4qqgigv-python3.13-webdataset-1.0.2-dist \
  /nix/store/425xpmg9xgffch3xilxqxpcf4v8pa8mb-python3.14-mmcv-2.2.0 \
  /nix/store/51f3ac60dpqwg996xm8641v1hgb3rf9s-python3.14-mace-torch-0.3.16 \
  /nix/store/x9vk0akxwp03rswzrc4j2v7401snjm0f-python3.14-wikipedia2vec-2.0.0 \
  /nix/store/fk8h82bqc93a65bcc0vs98k8sydp31q2-python3.14-mmengine-0.10.7-dist \
  /nix/store/9nzlqb23ir1z84qb4v8qwyrp2zpw4s2i-python3.13-mmengine-0.10.7-dist \
  /nix/store/di91vxnij1hys2d1k5cc613ngn1xj4i9-python3.14-mace-torch-0.3.16-dist \
  /nix/store/v3m2n28bqdv0mqsdjm89sfkd8hn1yjpr-python3.13-lmdb-3.0.0 \
  /nix/store/26hh44h67l4qfgvp148bmlvz1gav4aw4-python3.14-open-clip-torch-3.3.0-dist \
  /nix/store/gj7wrrw8v9w2mirghl3f9sdngf2pvn2r-python3.13-paddleocr-3.7.0-dist \
  /nix/store/bx0f69rrz96fm1bj7rp1pbdwnggxynq3-python3.13-mmcv-2.2.0-dist \
  /nix/store/xzxb5kr3arj57363qc8d8x6q9xqm4mav-python3.14-lmdb-3.0.0-dist \
  /nix/store/iws62sd1ndq7by656m02424wy7wjv36s-python3.14-wikipedia2vec-2.0.0-dist \
  /nix/store/2kiq3iwq07ni8nn566jm3i3xhw0agd2z-python3.13-lmdb-3.0.0-dist \
  /nix/store/s4wp4rv0iwsh3am46h1ap9jndsvgrfhq-python3.13-mace-torch-0.3.16-dist \
  /nix/store/0ba3hlr10vkgsf4g4kvx8hllvkq11f53-moonraker-0.10.0 \
  /nix/store/47p7aqif0ljzq20kk8ni06gkxhawwpc2-python3.13-mmcv-2.2.0 \
  /nix/store/iqjnazxqbbp6md41skawcjkyydzpmac2-python3.14-open-clip-torch-3.3.0 \
  /nix/store/m6lzvpwx3qlfba3sh76dr7a138hblx08-python3.13-open-clip-torch-3.3.0 \
  /nix/store/1blbzhllqnbxpjn9wymdjdc044gr343z-python3.14-webdataset-1.0.2 \
  /nix/store/a47bc9y62jkna1s3jm9pivpj0gpizqyi-python3.13-wikipedia2vec-2.0.0-dist \
  /nix/store/mrshdj7lwyd07nanwgz7vgy0c4ixmf4f-python3.13-paddleocr-3.7.0 \
  /nix/store/gbmfkfgsdkq7yybm1im02w7bs8ag8g46-python3.13-mmengine-0.10.7 \
  /nix/store/4k7z68k6fhlxd14nbrnav245ld8vns0s-python3.14-lmdb-3.0.0 \
  /nix/store/al85n0s6dvnmrxc42c3wbfi9n2isamm8-python3.14-mmengine-0.10.7 \
  /nix/store/a4shz3dca1n1wl58d9f3in1dh3gms8g3-python3.13-mace-torch-0.3.16 \
  /nix/store/rmf0rlzywm6ylaa2c7p83c9irq0sqcp8-python3.13-webdataset-1.0.2 \
  /nix/store/9cz8y3xcc6hb22i7kyfxq0rspk3vhnwf-python3.14-mmcv-2.2.0-dist \
  /nix/store/rqnwra4vdbfxl64jvvl8pwzcw9mf0gf9-python3.13-wikipedia2vec-2.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nwn3bcn51syg43ih53r916n9mx0s5p12-python3.14-wikipedia2vec-2.0.0 \
  /nix/store/1rndps9m6z2xvnbs5g7kpakwy3sw4hp5-python3.13-wikipedia2vec-2.0.0 \
  /nix/store/y3vj549177456srlza2w55m3831xfkqg-python3.14-webdataset-1.0.2-dist \
  /nix/store/2jj0mn7xhg38h20ii81523y4xa0hsfyd-python3.14-mace-torch-0.3.16 \
  /nix/store/nrayrhs27w6p1rdgn1a01yl2jh2sd4fi-moonraker-0.10.0 \
  /nix/store/bxc0rv0fff39aa1v3r9bfhw6kh0rbs30-python3.14-open-clip-torch-3.3.0 \
  /nix/store/j8s94j8r0ywsbs1hby3ggz95g209v5zm-python3.14-lmdb-3.0.0-dist \
  /nix/store/z93k99x1sr54r5xz1a5dmhasnhi1kxbb-python3.14-lmdb-3.0.0 \
  /nix/store/xj69nvpjprzah5v3qgqvi26pvjfmjpb7-python3.13-open-clip-torch-3.3.0-dist \
  /nix/store/cl6dxqxam1cc15apvbsddi42srxnkd54-python3.14-mmcv-2.2.0-dist \
  /nix/store/rvqx1ws0c7pmbrlvcyv59js1k4kzspgy-python3.13-webdataset-1.0.2 \
  /nix/store/481d48s3ha5j5xfx11q0nrnh1qx8yn8a-python3.14-mmcv-2.2.0 \
  /nix/store/grsl4yi645ng3xd2hbia2a1szsynmp5s-python3.13-mmengine-0.10.7 \
  /nix/store/9w0llxx7qqc3x50w0j16dsr5rhrlm3b9-python3.14-mace-torch-0.3.16-dist \
  /nix/store/s0r3fy6j9gl2rxr99rq49rg231d9qjg0-python3.13-wikipedia2vec-2.0.0-dist \
  /nix/store/0l3v9pyh1af0fd05n2931wbrdjvfhr6b-python3.13-open-clip-torch-3.3.0 \
  /nix/store/qfp918xklhmjsc1gz6qspbp7b6jlfn33-python3.14-mmengine-0.10.7 \
  /nix/store/0b0bp43qywix66wfd3kqjx0qyglc289g-python3.13-mace-torch-0.3.16-dist \
  /nix/store/9gyp1m2m9x9j1j046kf73xdjv6y0yi28-python3.14-webdataset-1.0.2 \
  /nix/store/66rf41d7j7g806k1l3k6h1ygryglrb50-python3.13-mmcv-2.2.0 \
  /nix/store/9vb1p81m9m2yqm4j1pvh9l9llwwca07k-python3.13-mmcv-2.2.0-dist \
  /nix/store/rnqmrqf0px92382c9zyd1pdwiw36rnnz-python3.14-mmengine-0.10.7-dist \
  /nix/store/bd4225lm9r4zvqkm4wlrb1jqqq18h55i-python3.13-lmdb-3.0.0 \
  /nix/store/cmbc5gjwn9vzy9v491dd3vrmb9s4p0h5-python3.13-webdataset-1.0.2-dist \
  /nix/store/szq728iy82d0ymbhd33kdyay5i1dkbx3-python3.13-mmengine-0.10.7-dist \
  /nix/store/cgq7a31y3j58c63a8s2736fhk5bz03x8-python3.13-mace-torch-0.3.16 \
  /nix/store/qb3bnjbk3m7dnj0i49bim2pi77xfjlqq-python3.13-lmdb-3.0.0-dist \
  /nix/store/m21z65vv3a4yrwiha2260gz2hqzknqvd-python3.14-wikipedia2vec-2.0.0-dist \
  /nix/store/rvviqcksg774k3ymrl5qc552xi0i71dh-python3.14-open-clip-torch-3.3.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jcz6ihp0m4x8qq3qdg2yipcz4bd96nw1-python3.14-lmdb-3.0.0 \
  /nix/store/vch3sa7q7dbkabm2g2z2zcaaq8q3pcr7-python3.14-open-clip-torch-3.3.0-dist \
  /nix/store/laah3sx7ilycinyiq8mjvz3cncj9g276-python3.13-webdataset-1.0.2 \
  /nix/store/zd211xmx0baac0hrr7hirmc3bcjpi1h4-python3.14-mmengine-0.10.7-dist \
  /nix/store/sbmsw1db2dyzzvyid1pr1szpxrp5fnvm-python3.13-mmcv-2.2.0-dist \
  /nix/store/h08nzk1ds5rajmvhrc0yfdgbz103bx0d-python3.13-mmengine-0.10.7-dist \
  /nix/store/1ddqp8phxk05wwrk50q9j0lgvp3ygykv-python3.13-mmengine-0.10.7 \
  /nix/store/ckcws5gkqb24f81fpjs04rjsfavibsy1-python3.13-mace-torch-0.3.16 \
  /nix/store/cvkwdyxlg7sfip13vj78zb4jskni3wwb-python3.14-open-clip-torch-3.3.0 \
  /nix/store/2kacwrq3nbkii5w7x7yd5apbm856wlzb-python3.13-mace-torch-0.3.16-dist \
  /nix/store/2vp9pn33ic4yxhw8b73bwlyjyifn5cxv-python3.14-webdataset-1.0.2-dist \
  /nix/store/vxcmlwibjmjddpc2yvdjyyqv4incikiz-python3.13-mmcv-2.2.0 \
  /nix/store/bgn9phfcp9i45v3pj7vslaqmdh2msb13-python3.14-mmcv-2.2.0-dist \
  /nix/store/9gp7qkfin68xl7n0f3iqjndlmqsdqgcl-python3.13-paddleocr-3.7.0-dist \
  /nix/store/dq82j77m1i75zh4va79f2mqyyxq677y4-python3.13-webdataset-1.0.2-dist \
  /nix/store/j8hrsmvk6ahcjlcdj74pnb36xs9kwwj9-python3.14-wikipedia2vec-2.0.0-dist \
  /nix/store/z3gw7zk1w35b7p0xl0rk63qvqb4vij76-python3.14-lmdb-3.0.0-dist \
  /nix/store/dx3pvbkk4v8z10fn5d3qkd0fl0pqb6fl-python3.14-mace-torch-0.3.16 \
  /nix/store/jgplbn9p752mn39cddmarwqxwbdr31gm-python3.13-wikipedia2vec-2.0.0 \
  /nix/store/pa8nn52ji1p547p83zk7n367p8ppvfpb-python3.14-wikipedia2vec-2.0.0 \
  /nix/store/8wyigsyyc8iwbfnqz5mng78w1hrip7cl-python3.14-mmengine-0.10.7 \
  /nix/store/17x13rdgkzz5a5s7hylvdsmkr9x68sz3-python3.13-lmdb-3.0.0 \
  /nix/store/qn82lfqb58wc9my5sf9iz4w4vhyynw5z-python3.14-webdataset-1.0.2 \
  /nix/store/xffcr6fpxkr9w59ad0ypyzdf32q2civ5-python3.13-wikipedia2vec-2.0.0-dist \
  /nix/store/y1p0jdy517dj3gra9273l1gsglafjlpj-moonraker-0.10.0 \
  /nix/store/d43faa8g9ngp6701d4s79lbd7nkn7akd-python3.13-open-clip-torch-3.3.0-dist \
  /nix/store/ii47smbmlzgza35pd8f3anvbdhi2nsb5-python3.13-lmdb-3.0.0-dist \
  /nix/store/kb8vwfax68y7mx2j7k9wyhvf71m3vzz7-python3.13-paddleocr-3.7.0 \
  /nix/store/9ys4zfm297c12qif34g0q5l90is5dd0x-python3.14-mmcv-2.2.0 \
  /nix/store/krhp7xj3zvi8zxbndxqlkgz9f3pyvwl3-python3.13-open-clip-torch-3.3.0 \
  /nix/store/nzl8yj8l3mgxpk1qasysks027m1fkxsg-python3.14-mace-torch-0.3.16-dist
```
---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- python313Packages.lmdb
- moonraker
- python313Packages.mace-torch
- python313Packages.open-clip-torch
- python313Packages.paddleocr
- python313Packages.webdataset
- python313Packages.wikipedia2vec
- python314Packages.lmdb
- python313Packages.mmcv
- python313Packages.mmengine
- python314Packages.mace-torch
- python314Packages.open-clip-torch
- python314Packages.webdataset
- python314Packages.wikipedia2vec
- python314Packages.mmengine
- python314Packages.mmcv

---
### `aarch64-linux`

  :white_check_mark: 15 packages built:

- python313Packages.lmdb
- moonraker
- python313Packages.mace-torch
- python313Packages.open-clip-torch
- python313Packages.webdataset
- python313Packages.wikipedia2vec
- python314Packages.lmdb
- python314Packages.mace-torch
- python313Packages.mmengine
- python313Packages.mmcv
- python314Packages.mmcv
- python314Packages.webdataset
- python314Packages.wikipedia2vec
- python314Packages.open-clip-torch
- python314Packages.mmengine

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 16 packages built:

- moonraker
- python313Packages.lmdb
- python313Packages.mace-torch
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.open-clip-torch
- python313Packages.paddleocr
- python313Packages.webdataset
- python313Packages.wikipedia2vec
- python314Packages.lmdb
- python314Packages.mace-torch
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.open-clip-torch
- python314Packages.webdataset
- python314Packages.wikipedia2vec
