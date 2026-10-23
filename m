From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plover: 5.4.0 -> 5.4.3
Date: Fri, 23 Oct 2026 05:33:18 +0000
Message-ID: <557039.c6358186887@nixpkgs.nixlore.dev>
In-Reply-To: <557039@nixpkgs.nixlore.dev>
References: <557039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557039#issuecomment-6358186887
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023053318.w1KDRPh-YCtLJA_qWXIhLaP_YCsR8TtavCQWf4t_jEQ@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557039`
Commit: [`8c80e2b254d74fcf22139bfbc30f335a1876b908`](https://github.com/NixOS/nixpkgs/commit/8c80e2b254d74fcf22139bfbc30f335a1876b908) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8c80e2b254d74fcf22139bfbc30f335a1876b908..pull/557039/head))
Merge: [`452991e1ba896879a828402923296641e7eb64b1`](https://github.com/NixOS/nixpkgs/commit/452991e1ba896879a828402923296641e7eb64b1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39905812759/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/74vahyihbyyr60cn4db6n79ngmrwqwpr-python3.13-plover-last-translation-0.0.2 \
  /nix/store/0ni1q1priknh91sizbjvkx2qhwf7gs01-python3.14-plover-lapwing-aio-1.5.0 \
  /nix/store/x1sbz298b4npjlrdq8vfm2dkyxhph2v9-python3.13-plover-dict-commands-0.2.5 \
  /nix/store/n6qcl5jm5rh4yx4i81mml2dr4m771cjn-python3.14-plover-modal-dictionary-0.0.3-dist \
  /nix/store/rs5sjlcpi9k916633wdhdpx765dil2qf-python3.13-plover-lapwing-aio-1.5.0-dist \
  /nix/store/z5yff662y51k20zpi28pbz1xy40a1j7z-python3.14-plover-python-dictionary-1.2.1-dist \
  /nix/store/n1l4sa44p1vkbj7ar038lswrhnx1860q-python3.13-plover-stitching-0.1.0 \
  /nix/store/c76k7r9g1iw1ifcq20b2s3da3az2pvfh-python3.14-plover-last-translation-0.0.2 \
  /nix/store/8yw17r872qjillfyvd2cd5b8hazn58bs-python3.14-plover-5.4.2-dist \
  /nix/store/lb6qz9rn0y1p2mnmsif90bx4yxkxnm3n-python3.13-plover-5.4.2-dist \
  /nix/store/wn3f67m6ighsdqj242jyy6695m10vvp5-python3.13-plover-python-dictionary-1.2.1-dist \
  /nix/store/hazp72z04iw7mrb1nyk3m5qrr0yfr3sc-python3.14-plover-last-translation-0.0.2-dist \
  /nix/store/yc22i7mrcasnmpdr6n4zgm7f5iq0v24k-python3.14-plover-stitching-0.1.0-dist \
  /nix/store/pgaafg86dk8p8b6dm1faqpzs5a4mryn5-python3.14-plover-lapwing-aio-1.5.0-dist \
  /nix/store/zpphdzypj7cya89jvvhk0xkz3j54anv2-python3.14-plover-dict-commands-0.2.5 \
  /nix/store/fs982w2lncn6jhp8a5g1pggkm1czawnl-python3.13-plover-last-translation-0.0.2-dist \
  /nix/store/y1gk07q30gczp27n7lgmiicrmla0w3za-python3.13-plover-dict-commands-0.2.5-dist \
  /nix/store/mwzn06ms0yy349g6qa41g3y15mydqqmv-python3.14-plover-5.4.2 \
  /nix/store/n43s1mbjsjkllgfwf3vvf52hww48q7y8-python3.14-plover-modal-dictionary-0.0.3 \
  /nix/store/yqpd844rwhvar99z1k5191crp74igjjj-python3.13-plover-stitching-0.1.0-dist \
  /nix/store/k94nlc5hxxqhk7lgk9zdxjbavm3avdlr-python3.13-plover-lapwing-aio-1.5.0 \
  /nix/store/wrlah5a6s0mq8dwiwgwk1392mkmamnzs-python3.13-plover-modal-dictionary-0.0.3-dist \
  /nix/store/3igqq22d3z3ij3g6xywfri6ksd10zxcz-python3.14-plover-5.4.2-dist \
  /nix/store/0p8aq5ipy9w3cxfkf9avv57yxzjjd93x-python3.14-plover-python-dictionary-1.2.1 \
  /nix/store/mqhgy066gi984sqyrg0dih3mvf69ckd4-python3.13-plover-modal-dictionary-0.0.3 \
  /nix/store/sv20p3f20d7dsnwyd0l5s3px3035v1pr-python3.14-plover-dict-commands-0.2.5-dist \
  /nix/store/1x897zhx4kjz4sx9h331ix2cc7cb5hvs-python3.13-plover-python-dictionary-1.2.1 \
  /nix/store/kvh4bx0kjpg5xp4rvs001m9hy0c8vj45-python3.13-plover-5.4.2 \
  /nix/store/dxcw1kb3bbh8qwxjz5zas4c7vpzhp2d3-python3.14-plover-stitching-0.1.0 \
  /nix/store/ml1i3js5gw17am75d3x92ngqzsv5jz30-python3.14-plover-5.4.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/za8zh9i3qyr5wzn8fxq6mj0ibmcqaa7c-python3.13-plover-modal-dictionary-0.0.3 \
  /nix/store/l69vn0fml8b0wc18vsdz3hgbcxnds8vr-python3.13-plover-lapwing-aio-1.5.0 \
  /nix/store/xn13nd194qd2y82m0zxbsxwrwh9jdjg1-python3.13-plover-stitching-0.1.0-dist \
  /nix/store/bip7c2l07fn73fcpgmganyl2jj9h2321-python3.14-plover-python-dictionary-1.2.1 \
  /nix/store/c5jvqkd7nv2kplvphvwl64c0j0ybkfiw-python3.13-plover-stitching-0.1.0 \
  /nix/store/n179q0md649wil9sdp5lihpk3jjf7hsl-python3.14-plover-python-dictionary-1.2.1-dist \
  /nix/store/lcnfw1zs4fywjw0xmnwnxsylqyj0gs5z-python3.14-plover-last-translation-0.0.2 \
  /nix/store/z6xxrgy5fdc9498aqh7l01j2rbc2yacd-python3.14-plover-dict-commands-0.2.5-dist \
  /nix/store/w0wafgmywa26b4vsmp44xs809fzcxi3p-python3.13-plover-lapwing-aio-1.5.0-dist \
  /nix/store/4picg21wgg8x0ii5fk9ylglzwc0lf4kz-python3.13-plover-python-dictionary-1.2.1 \
  /nix/store/yadfj9k0bzi1ly3nlnf96d1v6l6zk8y0-python3.14-plover-stitching-0.1.0 \
  /nix/store/9l8q6p0cwmjlbmp12mr5m9c34nc4zaca-python3.14-plover-5.4.2-dist \
  /nix/store/92iiq9jq7s1shdsp4pcbprf50flix08q-python3.13-plover-5.4.2 \
  /nix/store/2bj4mh42yc7f1p5fqvhh7ch9sbp0v32v-python3.14-plover-lapwing-aio-1.5.0 \
  /nix/store/mj5ib8qzm1rx28m7zd2jyd22i7nmqal2-python3.14-plover-modal-dictionary-0.0.3-dist \
  /nix/store/1l1cjc47g5yabhl1ayag6hjjx2b2xc8l-python3.14-plover-last-translation-0.0.2-dist \
  /nix/store/f0mldmzjc1f1xx330xnhy5wbwxnnlzm3-python3.14-plover-dict-commands-0.2.5 \
  /nix/store/0qsns8f4xsy4x4kdad4qnyym2b9a238d-python3.14-plover-modal-dictionary-0.0.3 \
  /nix/store/fpxx9kcvfsgg49xmcazfhwpmr2n1669g-python3.13-plover-dict-commands-0.2.5 \
  /nix/store/cjzh46n08k24alklx5jd0f0ygjg6iz01-python3.14-plover-5.4.2-dist \
  /nix/store/38zf6v965y0a1i485ldp81yg92wk9k8g-python3.14-plover-lapwing-aio-1.5.0-dist \
  /nix/store/kwd33lhxj3wbmx3xl89kwdn96z1zp02q-python3.13-plover-python-dictionary-1.2.1-dist \
  /nix/store/m39c6573nmg32w2cf60gzq99fvxi2103-python3.13-plover-dict-commands-0.2.5-dist \
  /nix/store/9dfl0i1i3r76x69g3d93wimxph3cfqd7-python3.13-plover-last-translation-0.0.2-dist \
  /nix/store/yz8b762vklwcg1jj8zyk33rqkz5y0wwr-python3.13-plover-last-translation-0.0.2 \
  /nix/store/z1m9idfng473xwkxzdp4xy29b05iy1qg-python3.14-plover-stitching-0.1.0-dist \
  /nix/store/z44yl3hn4788w9lxfxf5i5m801r5jjax-python3.13-plover-5.4.2-dist \
  /nix/store/4ji6gpq0clbgvq06l412f4hh82p88y98-python3.14-plover-5.4.2 \
  /nix/store/s62is4z0rlk1mhlbpn2hh3qi73jkp0ii-python3.13-plover-modal-dictionary-0.0.3-dist \
  /nix/store/pa8xyz9qy2kqb1snq93gk7az0jj9clnh-python3.14-plover-5.4.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ygrs6mwcmn0h9byf9rpvxixh9yym1ikc-python3.14-plover-last-translation-0.0.2-dist \
  /nix/store/5s1sfw2qz2didh5zraywvs9rkpnlslx3-python3.13-plover-5.4.2 \
  /nix/store/x7kfqgfq9qjcm79ayfnbaclmi78z4wk7-python3.14-plover-stitching-0.1.0-dist \
  /nix/store/52k948v5qbqb6dazs0ghyx7snq4n69yv-python3.13-plover-last-translation-0.0.2-dist \
  /nix/store/rfgqb859zc6iz9y4vbqirvfb5ja28flk-python3.14-plover-lapwing-aio-1.5.0-dist \
  /nix/store/gyiwkkx1kprr7kil99yiv4350b0vikr5-python3.13-plover-dict-commands-0.2.5-dist \
  /nix/store/65vpnajh7jfaf94961qxiv4cxgp6xif3-python3.14-plover-5.4.2 \
  /nix/store/zkl933phlr4ljf88f56rhbi7pny7zxc0-python3.14-plover-python-dictionary-1.2.1 \
  /nix/store/vvxdzcqp36h30v4pnni06c8rm0n0psbx-python3.13-plover-python-dictionary-1.2.1 \
  /nix/store/7m6cczmdirpkxdnpyp217bbcva7yy31j-python3.13-plover-stitching-0.1.0-dist \
  /nix/store/wz0bjhgpvxhr4yzr67pl188cnm6hm1ph-python3.13-plover-lapwing-aio-1.5.0-dist \
  /nix/store/7b2j7rxx2y2xr3cbd25c2nhiqyykl539-python3.14-plover-dict-commands-0.2.5 \
  /nix/store/9bpdmd4hpwjysir7rf4688pwi0q4hjmk-python3.14-plover-python-dictionary-1.2.1-dist \
  /nix/store/vr5w7i5psgadfx6q7za2mviiq6x54wpq-python3.14-plover-5.4.2 \
  /nix/store/9fc220lrhs3h5qn00nhj0f3sdj0rkbcm-python3.14-plover-lapwing-aio-1.5.0 \
  /nix/store/gc1l8ihzh8y4b7l2vx9mm121ylqn4a6d-python3.13-plover-python-dictionary-1.2.1-dist \
  /nix/store/q7sfscb4r15dq2vnz2fm86c5dv873p06-python3.14-plover-modal-dictionary-0.0.3-dist \
  /nix/store/b974gdw4k7cnfpk4yp75s0wmgaxdvl0d-python3.14-plover-dict-commands-0.2.5-dist \
  /nix/store/ya7s12cl6135a53sj5qrg1qrm84zdq62-python3.13-plover-last-translation-0.0.2 \
  /nix/store/75kwgiqvs0cg9dss9721q0hra4fg7nwd-python3.13-plover-modal-dictionary-0.0.3-dist \
  /nix/store/bhiac9vfxplpdwc5gjphrs3cici6mn3q-python3.13-plover-dict-commands-0.2.5 \
  /nix/store/36mlwshih4vr66nfq709557bpz9a87ss-python3.13-plover-modal-dictionary-0.0.3 \
  /nix/store/mwjvgv72180l45dpy13ac78ihrfqr9zj-python3.13-plover-lapwing-aio-1.5.0 \
  /nix/store/2sccxmymayz9wv8f0frg9if922gk3aqg-python3.14-plover-stitching-0.1.0 \
  /nix/store/vynxkb2lqqjwh7lhd1yw0w6j5rmpqkn7-python3.14-plover-5.4.2-dist \
  /nix/store/n3gafrmfvziclby4hcrfv708bc8c76ny-python3.13-plover-5.4.2-dist \
  /nix/store/6fipz5w1zz2xv4w4d0ahh9xjm52r1cy7-python3.14-plover-last-translation-0.0.2 \
  /nix/store/0jlz814mbqjvwz43svgdglnyxhmmwvyh-python3.13-plover-stitching-0.1.0 \
  /nix/store/pibnyg2xckrkdgdqapijckavwv0m8gb6-python3.14-plover-modal-dictionary-0.0.3 \
  /nix/store/7xm1p9cvihjvsr4a3jd9vlgpaarh8fv6-python3.14-plover-5.4.2-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.plover-combo
- python313Packages.plover-combo

  :white_check_mark: 15 packages built:

- plover (plover_5)
- python313Packages.plover (python313Packages.plover_5)
- python313Packages.plover-lapwing-aio
- python313Packages.plover-last-translation
- python313Packages.plover-modal-dictionary
- python313Packages.plover-python-dictionary
- python313Packages.plover-stitching
- python313Packages.plover-dict-commands
- python314Packages.plover-dict-commands
- python314Packages.plover (python314Packages.plover_5)
- python314Packages.plover-modal-dictionary
- python314Packages.plover-python-dictionary
- python314Packages.plover-stitching
- python314Packages.plover-last-translation
- python314Packages.plover-lapwing-aio

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.plover-combo
- python313Packages.plover-combo

  :white_check_mark: 15 packages built:

- plover (plover_5)
- python313Packages.plover (python313Packages.plover_5)
- python313Packages.plover-lapwing-aio
- python313Packages.plover-last-translation
- python313Packages.plover-modal-dictionary
- python313Packages.plover-python-dictionary
- python313Packages.plover-stitching
- python313Packages.plover-dict-commands
- python314Packages.plover-dict-commands
- python314Packages.plover-lapwing-aio
- python314Packages.plover-last-translation
- python314Packages.plover-modal-dictionary
- python314Packages.plover-python-dictionary
- python314Packages.plover-stitching
- python314Packages.plover (python314Packages.plover_5)

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.plover-combo
- python314Packages.plover-combo

  :white_check_mark: 15 packages built:

- plover (plover_5)
- python313Packages.plover (python313Packages.plover_5)
- python313Packages.plover-dict-commands
- python313Packages.plover-lapwing-aio
- python313Packages.plover-last-translation
- python313Packages.plover-modal-dictionary
- python313Packages.plover-python-dictionary
- python313Packages.plover-stitching
- python314Packages.plover (python314Packages.plover_5)
- python314Packages.plover-dict-commands
- python314Packages.plover-lapwing-aio
- python314Packages.plover-last-translation
- python314Packages.plover-modal-dictionary
- python314Packages.plover-python-dictionary
- python314Packages.plover-stitching
