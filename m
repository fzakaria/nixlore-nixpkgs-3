From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scipopt-papilo: 3.0.1 -> 3.0.3
Date: Thu, 22 Oct 2026 15:41:30 +0000
Message-ID: <564607.c6344830933@nixpkgs.nixlore.dev>
In-Reply-To: <564607@nixpkgs.nixlore.dev>
References: <564607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564607#issuecomment-6344830933
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022154130.Ro5_sWpg_PZI_AdTk3SeGaoY1Z2RoqL4w_C_GdLXdUI@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 564607`
Commit: [`609c98e9061a73813673b05b3ed57abdc9b085c1`](https://github.com/NixOS/nixpkgs/commit/609c98e9061a73813673b05b3ed57abdc9b085c1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/609c98e9061a73813673b05b3ed57abdc9b085c1..pull/564607/head))
Merge: [`589e91b31767ee1b7389015208eb601abea3aa19`](https://github.com/NixOS/nixpkgs/commit/589e91b31767ee1b7389015208eb601abea3aa19)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39773239600/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d444ad4n25vy7grgy570si270bk6z3ln-python3.14-slothy-0.2.2-dist \
  /nix/store/q7sf4mjjn6mm3a2wb2nfbkr7dnnyi92k-python3.13-slothy-0.2.2-dist \
  /nix/store/pcc8kd5vv0x7fv1lgzfl7afxvdnwf38m-python3.13-ortools-9.15 \
  /nix/store/z12yhrbgzcg7xk1rgwc0kjx6ffpasxnk-python3.13-slothy-0.2.2 \
  /nix/store/wh5yl27zpl81f7jsc136lw2z1z3l0qg7-python3.14-slothy-0.2.2 \
  /nix/store/xpb35f92ysiahfcwb0yglcrw7xdrgqv1-python3.14-ortools-9.15 \
  /nix/store/vkdz4k0jqwv42q1c0gqgm9wrj2ndllwd-or-tools-9.15-python \
  /nix/store/3gbbkmqkvw36ck1zr6adrs3pgjsi2bky-python3.14-slothy-0.2.2 \
  /nix/store/8yyd0kz41cha7sasjg6lhp32wavhnqa5-python3.14-slothy-0.2.2-dist \
  /nix/store/86gvw4fhq2qxdx6m875rdgqip8mi6l8h-scipopt-gcg-4.0.1 \
  /nix/store/wf4y6ac5z5fsa1i0wc4x09gmhclvc1j3-scipopt-papilo-3.0.2 \
  /nix/store/rda9bd3zcbc69n0k30xa4w02h2d3d4qj-scipopt-scip-10.0.3 \
  /nix/store/06xbh0rip9ibi49qy1ydmr0gn5pp94v4-or-tools-9.15 \
  /nix/store/70bvw3ds7qn4nyybz7980q05zl7c5qyq-scipopt-ug-1.0.1 \
  /nix/store/2vykvzlj79a5m9ygrgrbml7hq1pqm2vk-openroad-26Q2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b0h19qjjxg538mcc1v7allbgfnrdi62k-openroad-26Q2 \
  /nix/store/mlp5lvdfiqc9ksd3ds45mmkifp53vbda-python3.14-slothy-0.2.2-dist \
  /nix/store/spnfc1rrslidc1jfxvmbx04ij7ijd7vv-scipopt-gcg-4.0.1 \
  /nix/store/hk9gq03razwv6gv1mhkiyf1xczbrbzc6-python3.13-ortools-9.15 \
  /nix/store/8qsp0kdmfdmv0bmbs467zz4vmqan72ld-python3.13-slothy-0.2.2 \
  /nix/store/r7s2f1izr7617nd91sr2q47rf0wk11vd-scipopt-papilo-3.0.2 \
  /nix/store/gp5jaizflxr0czs6nmk4ragfbz0nm5pf-python3.14-slothy-0.2.2 \
  /nix/store/fqbjm1ifkdn61w87dh22vx75m1hnyx7c-python3.13-slothy-0.2.2-dist \
  /nix/store/7vw6hsq1wl972c7m38jawbnf6ji9wvb0-scipopt-scip-10.0.3 \
  /nix/store/1xgmj7vq34g4bs5yrb4z4ww0w0j02pzz-python3.14-slothy-0.2.2 \
  /nix/store/39z2aqajlv2w7wpd9zagq9cdzixj3p9d-or-tools-9.15-python \
  /nix/store/8c1rxyhjsbcrkyn31nvlm0pyd29769gs-or-tools-9.15 \
  /nix/store/h1gpqbvz6m6cxlva6d6giipfx7lxs4r3-python3.14-ortools-9.15 \
  /nix/store/0fs70bzhjhc09xfj5biri2bzfjr8xm7p-python3.14-slothy-0.2.2-dist \
  /nix/store/f2wizmh49vl1ywfip08b3l17p6z8hism-scipopt-ug-1.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m355m1n2h0px1z6h206pd2gqcqb3a5ca-scipopt-scip-10.0.3 \
  /nix/store/fizja5nxp25ad7dcsk9jd7w47m13xcbb-scipopt-papilo-3.0.2 \
  /nix/store/znjsx650c50nz0d6gi5xcxr156wrb0gg-scipopt-ug-1.0.1 \
  /nix/store/h3sfn633z31wnvg43pcp59agxpgs8qav-or-tools-9.15-python \
  /nix/store/i5pbidf7irypprxdamhsb514x0y9b45v-scipopt-gcg-4.0.1 \
  /nix/store/v1jjy38m9fs44s49ywjnnab1h0l59qw9-or-tools-9.15
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- librelane

  :white_check_mark: 11 packages built:

- or-tools
- openroad
- python313Packages.ortools
- python313Packages.slothy
- python314Packages.ortools
- scipopt-gcg
- scipopt-papilo
- scipopt-scip
- python314Packages.slothy
- slothy
- scipopt-ug

---
### `aarch64-linux`

  :x: 1 package failed to build:

- librelane

  :white_check_mark: 11 packages built:

- or-tools
- openroad
- python313Packages.ortools
- python313Packages.slothy
- python314Packages.ortools
- scipopt-gcg
- scipopt-papilo
- scipopt-scip
- python314Packages.slothy
- slothy
- scipopt-ug

---
### `aarch64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- openroad
- python313Packages.ortools
- python313Packages.slothy
- python314Packages.ortools
- python314Packages.slothy
- slothy

  :white_check_mark: 5 packages built:

- or-tools
- scipopt-gcg
- scipopt-papilo
- scipopt-scip
- scipopt-ug
