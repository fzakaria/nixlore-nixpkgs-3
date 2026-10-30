From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-calamine: 0.8.3 -> 0.11.0
Date: Fri, 30 Oct 2026 16:40:23 +0000
Message-ID: <576325.c6528096978@nixpkgs.nixlore.dev>
In-Reply-To: <576325@nixpkgs.nixlore.dev>
References: <576325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576325#issuecomment-6528096978
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030164023.UgxgfxXTOTqDR6walAqbm2QSW0JsGqtqN8dbQZvitIQ@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 576325`
Commit: [`3f77d528365c0da888af3dc5027d2e09b1eeec1b`](https://github.com/NixOS/nixpkgs/commit/3f77d528365c0da888af3dc5027d2e09b1eeec1b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3f77d528365c0da888af3dc5027d2e09b1eeec1b..pull/576325/head))
Merge: [`aac937457f718822a0e32cd81080f2ed3cf0b6df`](https://github.com/NixOS/nixpkgs/commit/aac937457f718822a0e32cd81080f2ed3cf0b6df)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41070211359/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gj955l02magmscbkdf5yqa7v55pyqplw-python3.13-dm-sonnet-2.0.2-dist \
  /nix/store/8pffwv565625rwbiwvymhf7rbccc8bk1-python3.13-unstructured-inference-1.1.7-dist \
  /nix/store/rm8bnxpzcjac9c2jfsj0d647077cmvfq-python3.13-tensorflow-datasets-4.9.10 \
  /nix/store/k3hvfhvz6d1dp7dbhcqiy143jdc80zzz-python3.13-pandantic-1.0.1 \
  /nix/store/nv4ffzjvh76cbq84ih3fl5262sga89bl-unstructured-api-0.1.2 \
  /nix/store/97s8vy5wadkbmr9q5yi9jvfyf719w7c5-python3.14-markitdown-0.1.8-dist \
  /nix/store/x9xljv5w96csg4ng39mpgifnw4v3qvgb-tocpdf-0.3.9-dist \
  /nix/store/ip1pf1j2spwmk00bs8n6a8sk1lvf7ygc-python3.13-pdfplumber-0.11.10-dist \
  /nix/store/2xg8arns4gi9ja0a70qdbd5l7lhmwv4m-python3.14-unstructured-inference-1.1.7 \
  /nix/store/vh2h8g0jdzvg1gxn9pxjl0z82m5j05sr-python3.14-pandera-0.33.1 \
  /nix/store/vpbv1dc0radmf80agm7w2sq988ylw1qf-python3.13-python-calamine-0.9.0-dist \
  /nix/store/z8h7d96r2vwij5vmsf141s9b02b0xnkv-python3.14-meshtastic-2.7.11 \
  /nix/store/g3dmrzxkb2klirrxrffd4q2b0aj1jvzp-python3.13-dm-sonnet-2.0.2 \
  /nix/store/3afkvr4bdvd5cjawvj4dn7khp1jpj8fw-python3.13-markitdown-0.1.8-dist \
  /nix/store/6vpn4mvh8kilfac7yd5k5rscsh3282ks-python3.14-pandantic-1.0.1-dist \
  /nix/store/60nv8nw6kjjnd8dk94mdkyjph37aypla-python3.13-layoutparser-0.3.4-dist \
  /nix/store/3vkcv4l558k3l311s5xlks3iq0fw0acw-python3.13-markitdown-0.1.8 \
  /nix/store/nsfvvli0rmljxkiwwqjxzxicn823bgml-python3.13-unstructured-inference-1.1.7 \
  /nix/store/izazahr4h57g6r7pm64sj8n0ksjnzmi9-contact-1.7.2 \
  /nix/store/b1rj6w7kb99fml34jwnjymfmnahzhs9c-python3.14-meshtastic-2.7.11-dist \
  /nix/store/wfxx763b0f0i7zy6w2pi32k1a2j92pfq-python3.14-meshtastic-2.7.11-dist \
  /nix/store/sd7ramj2wbzd5hsz3bf7i3zfvk3pd0yl-python3.13-mlcroissant-1.1.0-dist \
  /nix/store/7h2nns9xdkswqa4lxqihcqcikv7xfw4j-aclpubcheck-0.1-unstable-2026-09-11 \
  /nix/store/x1m9c0h0sfnid2wchvahq2kr38638s39-python3.14-python-calamine-0.9.0 \
  /nix/store/zcdiljmlap0cb8yjb3zzb5gl6hp1g6ws-contact-1.7.2-dist \
  /nix/store/i00b1imhms1g7cb9yyrn8ys4frdy51bj-python3.14-meshtastic-2.7.11 \
  /nix/store/kl7lkysynak14nhf9q3ilfnwrgi6hayq-python3.14-pandera-0.33.1 \
  /nix/store/3dck5rnj2dyjr7rhqdyaqp8xb7sf6zgl-python3.13-mlcroissant-1.1.0 \
  /nix/store/x6bp40qsxsw9knf7266n3zgj59zacvwp-python3.14-markitdown-0.1.8-dist \
  /nix/store/cklip8mp7b71jiichw9qng8wfgqvp52p-python3.14-layoutparser-0.3.4 \
  /nix/store/j8s3d5k1bkxnna79ajqzcqzskz562mp3-python3.13-layoutparser-0.3.4 \
  /nix/store/vlf6kqb6i7p7a20ykqg62faw2g962gs8-convertx-0.20.0 \
  /nix/store/walw8i63qycpqjarz3lpvg8h6al2jpam-python3.14-markitdown-0.1.8 \
  /nix/store/gl090ijkrmclivg4nr9l3cxg2qbl3yyf-python3.14-pdfplumber-0.11.10-dist \
  /nix/store/4iav8pw9cliy84jk1gggkl149qgx4lrx-python3.14-unstructured-inference-1.1.7-dist \
  /nix/store/hml8cfnfsrbn1xg2iy2lgg0dffbl6drn-python3.14-layoutparser-0.3.4-dist \
  /nix/store/l3347a9ami7hv0xgh1zdg1xm692s2w0w-markitdown-mcp-0.1.8 \
  /nix/store/mwhycq183ivq2n5i7nz7mss80hnm57b3-python3.14-pandera-0.33.1-dist \
  /nix/store/xid9q7a5q3i5piv0bqd98dgia1mphnif-python3.13-python-calamine-0.9.0 \
  /nix/store/4y886h7y4faxnk5970f7q76rs92znni5-python3.14-markitdown-0.1.8 \
  /nix/store/yy5hbyh9ah9d8zrnp5mmqlmgdsp4kj77-python3.14-pdfplumber-0.11.10 \
  /nix/store/d6z15158di7jssmlwgxamjr48cfm6y08-tocpdf-0.3.9 \
  /nix/store/fhyzxzdrq82srd76nzbz97gyy216aqny-python3.13-meshtastic-2.7.11 \
  /nix/store/q91swfh34ka8gj9qnzk2fz8sqbp6pp72-markitdown-mcp-0.1.8-dist \
  /nix/store/rw7f665j1li5wdp2k4xv9ycbm61dsipr-alpaca-9.2.5 \
  /nix/store/iws45hn76mc0bnwrgmgnp4l8vb8v81h2-python3.13-clu-0.0.12 \
  /nix/store/v2wbq1hyxzqj27dkfbhri03jlxakw4dg-python3.14-mlcroissant-1.1.0 \
  /nix/store/w2g5b71w3ypn8ddcfgzssdb8nq9bbc7q-python3.13-pandera-0.33.1 \
  /nix/store/6mc7bq5y2w4174gis2y70qbz2npwz17w-python3.14-python-calamine-0.9.0-dist \
  /nix/store/y4zk6g5yb2avh7n4r6vhm8i6bxzwykf0-python3.14-mlcroissant-1.1.0-dist \
  /nix/store/4b5xc357h51xm7jr2hjjbbr4gc08nlys-python3.13-tensorflow-datasets-4.9.10-dist \
  /nix/store/imahax1g532v6r2pr1lj45jlfisnrz76-aclpubcheck-0.1-unstable-2026-09-11-dist \
  /nix/store/v2npsvrhcxyi74ip07fs4nqgjlch9lpn-python3.13-meshtastic-2.7.11-dist \
  /nix/store/l5c6vjrj7kyzfvsfh9rfl0c5g1c9p7v5-python3.14-pandera-0.33.1-dist \
  /nix/store/qjxn22d2lyf4q5hsccrfqhh8gaaambyk-python3.13-pandantic-1.0.1-dist \
  /nix/store/7994bccfgx73g7mwsyy4rghymidn3a52-python3.13-pandas-stubs-3.0.5.260914 \
  /nix/store/04afcqa34vv2dwrld8g3bmgwiiwzzmhd-python3.13-pandera-0.33.1-dist \
  /nix/store/nflv5sz641p7j5m1x1306hcy4yl8s8b7-python3.13-pdfplumber-0.11.10 \
  /nix/store/0h4qwvb20zqcximf37r0ascfywvq43cw-python3.14-pandantic-1.0.1 \
  /nix/store/v8p0s4wp2fb42iw8ifv8r738qka1k769-python3.13-pandas-stubs-3.0.5.260914-dist \
  /nix/store/lg9maj8xxfgq8yf7xyyhh9h0y0mf6xzb-python3.14-pandas-stubs-3.0.5.260914 \
  /nix/store/bwi4rf4hi6w0cmiy80kfjivxs990c85c-python3.14-pandas-stubs-3.0.5.260914-dist \
  /nix/store/daq3jw51fkqx5pk1i7z8663p1hrg8h2l-python3.13-clu-0.0.12-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fz1n4crahgpvhsjwhnpk7j3addrq0n3y-python3.14-pandera-0.33.1-dist \
  /nix/store/9xw4dc9vyvxmsxff0w38np5akmyn1122-python3.14-pandera-0.33.1 \
  /nix/store/1axj3jr62x1nv8m9viqa8a5q6kb3xbl0-tocpdf-0.3.9-dist \
  /nix/store/hjvr2bwjr4rllivk0b6ljz7sn0shd3h7-python3.14-pandantic-1.0.1 \
  /nix/store/403wmhlfc2bza35kz7c856yns2ra1czb-python3.14-mlcroissant-1.1.0-dist \
  /nix/store/rsn8994mrnp6lhg502wfacv40nrq0bqg-python3.13-pandera-0.33.1 \
  /nix/store/x1xr0dhr5nnbw84rykggr36ilvc3rjqi-python3.14-pdfplumber-0.11.10 \
  /nix/store/5hgvfv9kw7slpaav11rv7zj5g5xr597d-python3.13-python-calamine-0.9.0 \
  /nix/store/dgl45fd9pagdkzvzzi1f5a9ixzpa4w8s-markitdown-mcp-0.1.8-dist \
  /nix/store/wgcqq0fy579c6vpq3dcbry8ymw8cy6wa-python3.13-mlcroissant-1.1.0-dist \
  /nix/store/23zi2qirrbp43dzvhhx6ix94k0zirai6-python3.14-pandas-stubs-3.0.5.260914 \
  /nix/store/vcmzjp5lcg8z4w0zhprwjvmwd6wasf62-python3.14-layoutparser-0.3.4-dist \
  /nix/store/s2wavh3m65xx6y6cmda87ksn23hcpdwl-python3.14-meshtastic-2.7.11-dist \
  /nix/store/740v6cv5q66g7x3z8g7q0lswwbh2lxdp-python3.14-python-calamine-0.9.0-dist \
  /nix/store/xakd1vnhc8q41hil7jahlqbjmbm0shgd-contact-1.7.2-dist \
  /nix/store/fsda8ci3r317s5a44fw3m18mhla74pwp-python3.14-pdfplumber-0.11.10-dist \
  /nix/store/ivwlw2gj7450876di0zkv9391rdchfff-python3.14-layoutparser-0.3.4 \
  /nix/store/748cj4pkbwkzlwihchb5i8zysynbjssh-python3.13-meshtastic-2.7.11-dist \
  /nix/store/avm4g4s7qrg1cw4af7rlrr3di412g15z-python3.13-pandas-stubs-3.0.5.260914 \
  /nix/store/9gr8miyfjd5aj1m1djk54946rkqz4wyn-python3.14-mlcroissant-1.1.0 \
  /nix/store/g8sxsf6zavg02h1nj5lq7nbk5sgh1a3v-python3.13-layoutparser-0.3.4-dist \
  /nix/store/6jg8cj12i4lqi6xbd0v96nagndifmlzd-python3.14-pandas-stubs-3.0.5.260914-dist \
  /nix/store/dh65zapa74hiasr5zh2p3fih5rwri4ds-python3.13-pdfplumber-0.11.10 \
  /nix/store/16nv1vp62svql4z47yihq78p8rappdkp-python3.14-pandera-0.33.1 \
  /nix/store/1v5cd559xyf3j7vs8416gixw3vqj42nk-python3.13-python-calamine-0.9.0-dist \
  /nix/store/s91gg4q3fivpbdw4r9ah6bfbph93k04r-convertx-0.20.0 \
  /nix/store/32f6jyzgmdhxdd1jlsrl182mlp9483lq-python3.13-pandantic-1.0.1-dist \
  /nix/store/0j5pj5ma8wjkn6zlcy242z2nlw4pbvkx-python3.13-pandera-0.33.1-dist \
  /nix/store/gl9rbk6qfr9bzq1g0j947n671hmwn9i9-aclpubcheck-0.1-unstable-2026-09-11-dist \
  /nix/store/zsjlfgxhj15yinna53922mxrr7qjhj4s-markitdown-mcp-0.1.8 \
  /nix/store/hd0ig07llqz9kxrn9qsjpl34k98l9d22-python3.14-python-calamine-0.9.0 \
  /nix/store/gw8akcsabvgfj39x0d7rfr7pl1sa7v98-python3.13-meshtastic-2.7.11 \
  /nix/store/0fqgwdkfk1a41bw1zmffbhdqjr3hbmri-python3.13-pdfplumber-0.11.10-dist \
  /nix/store/lxyl6m0xi5rigpjyyfjr3fblb7r23qcm-python3.13-mlcroissant-1.1.0 \
  /nix/store/id8phdnafagrphypakwicnnsrl595d8c-alpaca-9.2.5 \
  /nix/store/f7ym2ddgy1x6vb8x1zl35jmlf1kd2a36-python3.13-pandas-stubs-3.0.5.260914-dist \
  /nix/store/gaqibzgcr8kg825ns4fk9zxbcyh23j7j-python3.14-pandera-0.33.1-dist \
  /nix/store/z93fjpbfbhzhkk9mp2gada65ig4h9him-python3.14-pandantic-1.0.1-dist \
  /nix/store/zdp8lv68naza72cwh926br19k1l7bs1p-python3.14-meshtastic-2.7.11 \
  /nix/store/l00j5vn7mbx6m8swlv83lfqa77zlq6am-python3.14-meshtastic-2.7.11-dist \
  /nix/store/kd83gjsd0ark8c1ijxilbxrm190mq6w9-aclpubcheck-0.1-unstable-2026-09-11 \
  /nix/store/13r1lai6f429jfyqyzsz47avprz23yb9-contact-1.7.2 \
  /nix/store/nc80wpx3q1qyxv91iwhlw3nnjkdlvmmy-tocpdf-0.3.9 \
  /nix/store/vmpfn6m49f5rjk0j47mfda40l6dikjsa-python3.14-meshtastic-2.7.11 \
  /nix/store/bi5kzlpyvwxd8cry5khmvd94aqv01kwf-python3.13-pandantic-1.0.1 \
  /nix/store/0dpmgcxw1zirbg07wvwdvssw2x7pyqcw-python3.13-layoutparser-0.3.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/za9z2q9bnwkivcd0j0z587v2436j8msy-python3.14-mlcroissant-1.1.0 \
  /nix/store/xdqcik6f8lmb00km7zy0w5g10qn09w74-python3.14-markitdown-0.1.8 \
  /nix/store/v9mmsyjz8yd1p3gk0z6m01f5psha3jdx-python3.13-layoutparser-0.3.4-dist \
  /nix/store/wra3mzp0izrfmshr5msjfrk5k7cbnrin-python3.13-pandantic-1.0.1 \
  /nix/store/v364iw7m6xz8c6i48s5wm133fv13rlxd-python3.14-python-calamine-0.9.0 \
  /nix/store/iqajplbywvzxsi6pcax9k3cgw57b6yf7-python3.13-pandas-stubs-3.0.5.260914-dist \
  /nix/store/s805vphsbkncgzb464pvq48ii02rd7rs-python3.13-mlcroissant-1.1.0-dist \
  /nix/store/ccfb0bm3hhfz3kdfg5ai0bshf9nnw9h8-markitdown-mcp-0.1.8 \
  /nix/store/bbsxskk3m2p3sagcv16556mgkmq5zr0w-python3.13-python-calamine-0.9.0-dist \
  /nix/store/rrbjwv9sfx1jv5h4v5fda1db0rjxilzn-python3.14-layoutparser-0.3.4 \
  /nix/store/a7arh9v8ivl3b625zajc5sxknvka2ask-python3.14-mlcroissant-1.1.0-dist \
  /nix/store/gqrxjlp7imzs9idbvdbyjdjgls8xqi0c-python3.14-markitdown-0.1.8 \
  /nix/store/r1jhzvg78ii5h7nix761lgykawh0dlks-python3.14-pandas-stubs-3.0.5.260914-dist \
  /nix/store/13ndf1cqkd5f8yg4sv37pad2y8p80d98-python3.14-layoutparser-0.3.4-dist \
  /nix/store/zdx4gsd164vjipkpnplmzg3h5r33s3ij-python3.14-pandera-0.33.1-dist \
  /nix/store/93yqspa0nzb09hy8gcabsa4vss7npqr0-python3.14-pandantic-1.0.1 \
  /nix/store/6w4n18hbamfi3nrxkbrn9ck0x4v2g64v-python3.13-pandas-stubs-3.0.5.260914 \
  /nix/store/kvf5mnadf4jhmmixfk9f4kgjf1x5diby-python3.14-unstructured-inference-1.1.7 \
  /nix/store/5q9hbx32s1f5d60qvl2pippd5n000lg7-python3.14-markitdown-0.1.8-dist \
  /nix/store/sc7bil8p884xqk5ha96vk006hq113gp4-python3.13-mlcroissant-1.1.0 \
  /nix/store/j5mkhc6hmlvv7vzaxlm9frqq2imwxyx1-python3.13-pdfplumber-0.11.10 \
  /nix/store/w3h0ynq9ss6xiyciw088pa0lqngpph97-python3.13-pdfplumber-0.11.10-dist \
  /nix/store/wmm44s8mvmfmjn8k9ya3gdjs3kzwiqgx-python3.14-pandera-0.33.1-dist \
  /nix/store/cb7njk6ha677w9zkhzpd4ww8kg2dhf4b-python3.13-unstructured-inference-1.1.7 \
  /nix/store/5pw5bffnhwayv3k3m7gdwa5nifvbk9gv-python3.13-layoutparser-0.3.4 \
  /nix/store/nhi6hfjaampw2ibw6c6vqbk2saqaz59j-python3.14-unstructured-inference-1.1.7-dist \
  /nix/store/x0n4ha1cvwvcscpvbgqvx6bgv8cb4xv8-python3.13-pandera-0.33.1 \
  /nix/store/byk6z3gpcq2kq12dg4s7v64wwalg7n28-python3.13-pandera-0.33.1-dist \
  /nix/store/jwka394zx10m9nnmig4vr53532gff4xv-python3.14-pandas-stubs-3.0.5.260914 \
  /nix/store/yd87v6rls6l22yhxzi6rxww9fcijyhjm-python3.14-pandantic-1.0.1-dist \
  /nix/store/va4g0xmwz1ny0ldsbgh0vdrcdy6wndnb-python3.13-pandantic-1.0.1-dist \
  /nix/store/9kaazgma57qzwiwvh2xjalzwpspccd3f-python3.13-markitdown-0.1.8-dist \
  /nix/store/alfcfflkmlgk4r76ay45qp4v2pbgld53-tocpdf-0.3.9 \
  /nix/store/4pxm0jzzaw9z7r3fjwi5c9q99jcz4jal-python3.14-pdfplumber-0.11.10-dist \
  /nix/store/dc9qpj7fd3rv5gdckdcd7b3cjc4i82x3-aclpubcheck-0.1-unstable-2026-09-11-dist \
  /nix/store/qrpkas63r313vcmpj0vza5jjl91l27p0-python3.14-pdfplumber-0.11.10 \
  /nix/store/mjrqy18b4ffpranld8dc7i5bpc33m4a5-python3.14-pandera-0.33.1 \
  /nix/store/fzlzkilzqm4v1fzxh0ckfhdbjpsvsnh5-python3.13-python-calamine-0.9.0 \
  /nix/store/64qqbic4j0y7z2d8dzmb0dippi98vqj9-aclpubcheck-0.1-unstable-2026-09-11 \
  /nix/store/4cs4rvkhsmz13vwbx1z4zrgkwdvma0s7-python3.14-pandera-0.33.1 \
  /nix/store/9il2cspix88fccsirp8zk6zhwlsr3gl2-markitdown-mcp-0.1.8-dist \
  /nix/store/vjlf7m57kg1y1bf3crd2879lfcnqr0db-tocpdf-0.3.9-dist \
  /nix/store/zryljlh7lzjd86qk0czy2qhzbzg22g06-python3.14-markitdown-0.1.8-dist \
  /nix/store/b6fi1907jfj2gpkz0d9hacj6rhdrg0l3-python3.13-unstructured-inference-1.1.7-dist \
  /nix/store/bgpjy1qyijs9a0slh60vwymm3401iykv-python3.13-markitdown-0.1.8 \
  /nix/store/7ip3yz09nmp5h0bcyyyxd7ha2pfifxaj-python3.14-python-calamine-0.9.0-dist
```
---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- adscan
- crewai
- python313Packages.crewai
- python314Packages.crewai

  :white_check_mark: 33 packages built:

- aclpubcheck
- contact
- markitdown
- markitdown-mcp
- meshtastic
- pandera
- alpaca
- convertx
- python313Packages.dm-sonnet
- python313Packages.markitdown
- python313Packages.clu
- python313Packages.mlcroissant
- python313Packages.pandantic
- python313Packages.pandas-stubs
- python313Packages.pandera
- python313Packages.pdfplumber
- python313Packages.python-calamine
- python313Packages.tensorflow-datasets
- python313Packages.meshtastic
- python313Packages.unstructured-inference
- python314Packages.layoutparser
- python314Packages.markitdown
- python314Packages.meshtastic
- python313Packages.layoutparser
- python314Packages.pandantic
- python314Packages.pandera
- python314Packages.pdfplumber
- python314Packages.python-calamine
- python314Packages.unstructured-inference
- tocpdf
- python314Packages.pandas-stubs
- python314Packages.mlcroissant
- unstructured-api

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- crewai
- python313Packages.crewai
- python314Packages.crewai

  :white_check_mark: 24 packages built:

- contact
- aclpubcheck
- markitdown-mcp
- meshtastic
- pandera
- alpaca
- python313Packages.layoutparser
- python313Packages.meshtastic
- python313Packages.pandantic
- python313Packages.pandas-stubs
- python313Packages.mlcroissant
- python313Packages.pdfplumber
- python313Packages.python-calamine
- python313Packages.pandera
- python314Packages.layoutparser
- python314Packages.meshtastic
- python314Packages.mlcroissant
- python314Packages.pandas-stubs
- python314Packages.pandera
- python314Packages.pdfplumber
- python314Packages.python-calamine
- tocpdf
- python314Packages.pandantic
- convertx

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- unstructured-api

  :white_check_mark: 23 packages built:

- aclpubcheck
- markitdown
- markitdown-mcp
- pandera
- python313Packages.layoutparser
- python313Packages.markitdown
- python313Packages.mlcroissant
- python313Packages.pandantic
- python313Packages.pandas-stubs
- python313Packages.pandera
- python313Packages.pdfplumber
- python313Packages.python-calamine
- python313Packages.unstructured-inference
- python314Packages.layoutparser
- python314Packages.markitdown
- python314Packages.mlcroissant
- python314Packages.pandantic
- python314Packages.pandas-stubs
- python314Packages.pandera
- python314Packages.pdfplumber
- python314Packages.python-calamine
- python314Packages.unstructured-inference
- tocpdf
