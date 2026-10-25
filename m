From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.texttable: 1.7.0 -> 1.7.5
Date: Sun, 25 Oct 2026 04:01:23 +0000
Message-ID: <576140.c6393217939@nixpkgs.nixlore.dev>
In-Reply-To: <576140@nixpkgs.nixlore.dev>
References: <576140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576140#issuecomment-6393217939
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025040123.5XDt75WzaOTylJoIofaM1_CwozjS-NzuFSHe7oR_dD4@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576140`
Commit: [`669c9b65f4b22458a7d0bb7cff9bad6573e38633`](https://github.com/NixOS/nixpkgs/commit/669c9b65f4b22458a7d0bb7cff9bad6573e38633) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/669c9b65f4b22458a7d0bb7cff9bad6573e38633..pull/576140/head))
Merge: [`ee848f47d3725aaa4158a6289f60bde070d3147f`](https://github.com/NixOS/nixpkgs/commit/ee848f47d3725aaa4158a6289f60bde070d3147f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40152735609/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ic5mysplmqr6h2mbknid92ybzqmaaxyy-python3.13-graphtage-0.3.1-dist \
  /nix/store/z7s7cm9pmndwg72d8f9hv9syhwcdix9y-python3.13-kmapper-2.1.0-dist \
  /nix/store/986blymmc6m9ybrnv72fxwbpjcp04k6a-python3.13-fickling-0.1.12 \
  /nix/store/xji41474m4p5drcx50m5b2qi84cbkakw-flatten-references-graph-0.1.0-dist \
  /nix/store/0zzwriaksw1km4lyv8nyyg7p9kkjc6zl-python3.14-explorerscript-0.2.4-dist \
  /nix/store/x48qxny5lhpgjq7mr1c50q0a5xi9p93z-python3.14-explorerscript-0.2.4 \
  /nix/store/yc38warcnyb1hd8mgl9hg3y70n2922p8-python3.13-graphtage-0.3.1 \
  /nix/store/0nhsg7vrndx56zsb4phzk9ky9llfngpi-python3.13-pyexcel-xls-0.7.1-dist \
  /nix/store/9jcs8mwb5jhyd6ffbfq27wbz3snz3an6-python3.14-beets-ytimport-1.13.0 \
  /nix/store/n8mdyc0s9pqa8p18hyav9mg13zg4drd1-python3.14-iplotx-1.7.1-dist \
  /nix/store/igisazxbizhmkwh1cczd0xrwpxx9rdm1-python3.13-scikit-tda-1.1.1-dist \
  /nix/store/mk6va72k3h2bszn9hnb4y03ihlbzap1f-python3.14-scikit-tda-1.1.1-dist \
  /nix/store/zczix0x13bxlqryn2al0s2frqryg2xxj-python3.14-skytemple-ssb-debugger-1.8.3 \
  /nix/store/9xbv3pacsaqgk16s2mla58qazivq11i6-python3.13-textnets-0.10.5 \
  /nix/store/nngnh3x8l4wjsl4z0mb21896vaivxl4h-python3.13-skytemple-ssb-debugger-1.8.3-dist \
  /nix/store/xmysq5aq1gcnzhfzpkps2yzlfg69n0pd-python3.13-beetcamp-0.24.3-dist \
  /nix/store/br0vms3qp6hmjn6p5985w4ipsxrjy30k-python3.14-beetcamp-0.24.3 \
  /nix/store/q0k2j4q6s5rwbl51nh0dlq9sn3x351bj-python3.14-scikit-tda-1.1.1 \
  /nix/store/lqzs9mqwvn2yzhsq63n7khdnj65hca3j-dumpyara-1.1.0-dist \
  /nix/store/ycmdgvsg18w417cywbbgp8c8mhqkh5ba-python3.13-igraph-1.0.0 \
  /nix/store/s9l0czcmvjxdx8wxh3s4wl5vf6s1w7ir-python3.13-explorerscript-0.2.4 \
  /nix/store/8il9k92md0nrn94a27cx5h5f0aakcz4r-skytemple-1.8.4 \
  /nix/store/dnqp6r8iaidv0waz35ckz8ayhq1s9hr3-python3.13-beets-2.14.1 \
  /nix/store/zdywrxanpmbk4jivdq3nvv4nyvgyamyp-python3.13-pyexcel-0.7.6 \
  /nix/store/maxczjgf589fwsia4lcsnbbyxx3cjb4s-python3.13-beets-2.14.1 \
  /nix/store/k254zdxpqw0dp7vfskgjjip4iy24a4cb-python3.13-textnets-0.10.5-dist \
  /nix/store/fjr1d8gdwxpjvxaav3rbpxfb9yzcq0p3-python3.14-kmapper-2.1.0 \
  /nix/store/0p1wbkjkpfs0ki20x0m534igxz858sbd-python3.13-beets-ytimport-1.13.0-dist \
  /nix/store/h2wx043ksk5nga43inmvbpdqwxwii7s1-python3.14-texttable-1.7.2-dist \
  /nix/store/kqdlnknzvxhw94h5rxykl681vpqbd5w1-python3.14-beets-2.14.1-dist \
  /nix/store/bsiqwms7figw5vi8b5ylwwz1mk68kmgy-python3.14-skytemple-dtef-1.8.0-dist \
  /nix/store/d45m9cra3hddk31wb3p274yxbb3s5rxd-redlist-0-unstable-2026-01-30 \
  /nix/store/dp958zbhpxrdqrcgj4sh535rq3939zlz-esphome-2026.9.1-dist \
  /nix/store/fg6hllv1chrbr96kzwnas20r2sv1ba6b-aqtinstall-3.3.0 \
  /nix/store/55iz0h6xv6fgvgz51zx8kgvs3abwrysb-skytemple-1.8.4-dist \
  /nix/store/hjfrl521v3r8cvxci9k4hx8p36zvs3ss-fahrplan-1.1.2-dist \
  /nix/store/rah77amg88bj4vmxqb0zaky3352s01xs-python3.14-pyexcel-xls-0.7.1-dist \
  /nix/store/l76nqqblz8imxxfrjqcx1wj04pl9xs10-python3.14-pyexcel-ods-0.6.0-dist \
  /nix/store/6380cy6xqjp99jjd8vk98k4hhx5m34xs-python3.13-beets-alternatives-0.14.5 \
  /nix/store/zja1pqv1fs04hcxaj2g1cdi96s9v1qm8-python3.13-explorerscript-0.2.4-dist \
  /nix/store/z5ljdr5qjjiriipajqx39gzylbv4z6sl-esphome-2026.9.1 \
  /nix/store/hz10gyn9zh0bxkl8j1k2ya8wig5flp1n-python3.13-skytemple-dtef-1.8.0 \
  /nix/store/pp6bag83hs5s7p2f4li8j8xfymka570w-python3.14-beets-2.14.1 \
  /nix/store/cfg43bgj5a4a7h9m8hl7jwv7gqhg367r-python3.14-texttable-1.7.2 \
  /nix/store/aqa5pfl32afzf94jkgwxmb6w05w8i6gv-python3.14-py7zr-1.1.3 \
  /nix/store/smg1yr1c6zzfjc0l7hwi0xkq2vhvz01m-mktxp-2.1.0-dist \
  /nix/store/cszgq0bpww8469jln2lfq87w99nw58j7-python3.13-py7zr-1.1.3 \
  /nix/store/xqjibm2n108rs08ysfg3l4wqhy8vbpv2-python3.13-py7zr-1.1.3-dist \
  /nix/store/304y5g8qmcvj9mlq40ysk7qkc93ajxsk-python3.14-beets-alternatives-0.14.5-dist \
  /nix/store/r72il5676k467idnhfmyh631pbysdiw8-gamma-launcher-3.1-dist \
  /nix/store/zbpmvm9nc6404qinzxs4c9n70s63alpw-python3.14-textnets-0.10.5 \
  /nix/store/ahbipb5s6g8hxl85kswr90ixa76fgkqr-python3.14-beets-audible-1.6.0 \
  /nix/store/rx0w6xglvs3sc6qkypj1anira51sc6c7-python3.13-leidenalg-0.12.0 \
  /nix/store/y8s1gal17y7w92n0bvw11vslmb3wk5w1-python3.14-beets-2.14.1-dist \
  /nix/store/hqyq83bbxnkm23i8pycrrrj0z5x2m69c-python3.14-py7zr-1.1.3 \
  /nix/store/cv0gw9904k8vqgcynrwnklrzp153r604-python3.13-beets-audible-1.6.0 \
  /nix/store/i43mixpx5bry52jz5lcv8zsaxqb847ip-python3.14-beets-ytimport-1.13.0-dist \
  /nix/store/rx2yn1y2hbv0kin3bqv696lg7j4agrs3-python3.13-pyexcel-ods-0.6.0 \
  /nix/store/rw1ib39wv3s4nk22igah857r2p3sxpki-python3.14-iplotx-1.7.1 \
  /nix/store/i9n92ng85671x7ihqlyac90kr689j0g6-crosspatch-1.1.5 \
  /nix/store/9832acn5ksq5rhk1xsks7dkd53p7zsk5-python3.14-comicapi-3.2.0 \
  /nix/store/zaswkfl11sncip734jp0qq3a1sg2qbn5-python3.14-kmapper-2.1.0-dist \
  /nix/store/86nxlaqgchvy8cc7y7aia350iyyw1rpk-python3.14-skytemple-files-1.8.5-dist \
  /nix/store/8iqyi35nhilz2akq00rpnhi4psn6x1ai-python3.13-fickling-0.1.12-dist \
  /nix/store/nj529g665xww6nx7yqfyj6s1fv9x3m7z-python3.13-beets-importreplace-0.3-dist \
  /nix/store/83wj7241ga0q3r3jcy7bn49lwilisksx-python3.14-beets-audible-1.6.0-dist \
  /nix/store/n95mn2r0f7b6s420clqc9m4lnmmn2ssb-python3.14-skytemple-dtef-1.8.0 \
  /nix/store/k9z16h0y7i3y9hzai71rbkdnyqzd5ahp-python3.13-kmapper-2.1.0 \
  /nix/store/mlnj377189ch2xd4m3hribzx096cm0cl-python3.14-pyexcel-0.7.6-dist \
  /nix/store/rfglszaps1w0089mzaw71l87h9iv8n58-python3.14-igraph-1.0.0 \
  /nix/store/n40jvv9gzsn1dwmqpkz5azh8mxivzp19-python3.14-fickling-0.1.12 \
  /nix/store/b6zlbfjar00d8afc3iqzq9q24ljm47jb-python3.14-fickling-0.1.12-dist \
  /nix/store/rbl2h5wcmm57lk7fia2ns11ys0mfqcal-python3.14-skytemple-files-1.8.5 \
  /nix/store/46imrl2gh4rykj61sy8d782a641rh9yc-python3.13-beets-importreplace-0.3 \
  /nix/store/cqnndzrxhigfx4dvmc1wfb2yflh23ipi-redlist-0-unstable-2026-01-30-dist \
  /nix/store/f6i0xcxrm70l8wasww2c0axv537a7q9m-python3.14-beets-2.14.1-dist \
  /nix/store/d25xiq2c6ls3r1s2fg44sdd16c2byj35-python3.13-skytemple-dtef-1.8.0-dist \
  /nix/store/pc2g6lyq81lsfrkrgpqrc9whb5wy6jhx-mktxp-2.1.0 \
  /nix/store/8aly6713kh4fq4g8xx1c21920bjg74wn-python3.13-skytemple-files-1.8.5 \
  /nix/store/jsqxzmxxxnqdn5xz66jwbmxrzyvnp5z3-flatten-references-graph-0.1.0 \
  /nix/store/bgvvfpb1fakifsgrvyh9qgb5brb9q9p8-python3.13-scikit-tda-1.1.1 \
  /nix/store/02ncsjxa0hp0a79gychf87zsznixnb8q-python3.13-skytemple-ssb-debugger-1.8.3 \
  /nix/store/ww6lw570nf54c380wrf3h4mx7csm5ggy-vcsi-7.0.16-dist \
  /nix/store/k54rbs4bb8gh53vc5y0jr51i935ji4zm-calibre-web-0.6.27 \
  /nix/store/iybkpw4n506gkpaqcinmkwxdq001lvip-aurral-2.10.0 \
  /nix/store/afx6754v1ccw9zyyz1xxp6swcld8n95w-supergee-0-unstable-2023-11-21 \
  /nix/store/skzzis2xnsgj0wfhcysa8ik6akqs3p9g-python3.14-beets-importreplace-0.3-dist \
  /nix/store/g67dxl871k9dzjj45k2wxixgiqyzdhr2-python3.13-energyflow-1.4.0-dist \
  /nix/store/jn427i18qbrlkxm9rsirm51allb05xzy-python3.14-beetcamp-0.24.3-dist \
  /nix/store/lsi88w23hl6axxymgb16przr62r4gjk0-python3.13-beets-ytimport-1.13.0 \
  /nix/store/603h9y0cjc99kh3s62dnfr8gwxmc46m9-python3.14-leidenalg-0.12.0-dist \
  /nix/store/42mbkc3zi0yb4gnk62mvn0hnvbl1q02b-python3.13-pyexcel-ods-0.6.0-dist \
  /nix/store/gqnbr5wd8y85m6jlfv2dv9gml3c10h6c-python3.13-leidenalg-0.12.0-dist \
  /nix/store/3ymar651qddyaa5dbhqlx3l2hsyjm17w-python3.14-skytemple-ssb-debugger-1.8.3-dist \
  /nix/store/6klgj45rpdg5h8lmhp98pl6r1f5h1z8q-python3.13-comicapi-3.2.0-dist \
  /nix/store/g4lbsgcnz6kzybjs7ifz7bq282ils3j8-python3.13-texttable-1.7.2 \
  /nix/store/fppdyz6nmd1prnifps44rqgia2wcsv91-python3.14-textnets-0.10.5-dist \
  /nix/store/va7y2ynsznxdgymz2i71b78c3gag6bhb-python3.13-iplotx-1.7.1 \
  /nix/store/hachvfz2vr464n57718kia3mdi5f7iga-python3.14-leidenalg-0.12.0 \
  /nix/store/rvxbsf2zhdcp4fskab1bd2d9rmxdxaxd-python3.13-pyexcel-0.7.6-dist \
  /nix/store/dcrj7x8dwy8857ligpdkv23ybrpkfg5m-python3.13-energyflow-1.4.0 \
  /nix/store/59inq6ihk3ig865j4sxwfz3qjw1fwv9z-esphome-device-builder-1.24.0 \
  /nix/store/hm8ak9r4lkfpgsr4m6cas26r2xiqcnwc-aqtinstall-3.3.0-dist \
  /nix/store/rc8avg89jfy7f4l2zfi9d5gzpsa9q9q7-python3.14-igraph-1.0.0-dist \
  /nix/store/a24ifqm6f6p01mspjjf0i9b83x278xv3-python3.14-beets-importreplace-0.3 \
  /nix/store/qvsr02c2l967yipbrzrlxgg4al4zs08g-python3.13-iplotx-1.7.1-dist \
  /nix/store/ihq4ydjqc47had6jcmjvsxcy2kw74sfb-python3.14-graphtage-0.3.1-dist \
  /nix/store/5p3vaahkffljhskanwq4zaza8cwaiqsy-python3.14-beets-2.14.1-dist \
  /nix/store/xgjvb5a5f4lwd22wfq5ylq62yad9fn9s-python3.13-beets-audible-1.6.0-dist \
  /nix/store/vqznxg3ya2hzj5kkn4ccbd88qd1b39pa-vcsi-7.0.16 \
  /nix/store/dpbb6hfgj4ddd3h6pg2yxm5m34g10agn-python3.13-beetcamp-0.24.3 \
  /nix/store/2mi7dn4z4pnf28ahb7k78wwinxzq6zqr-python3.14-graphtage-0.3.1 \
  /nix/store/7vghz45lpj8w0vvnnhh7kx9wk5i5yxzw-python3.14-py7zr-1.1.3-dist \
  /nix/store/gzxmsxc1kprq6gf1y317q23hl5ic5pmh-python3.14-beets-2.14.1 \
  /nix/store/ca3w0nnaa6rdlf1fs9xaavvkfa44dj6l-python3.13-beets-alternatives-0.14.5-dist \
  /nix/store/ipr1hq9cjx65nq2cdmw5c5s1k9m48n7v-dumpyara-1.1.0 \
  /nix/store/iq6n0mls6h82f1ly6sk1mavfmq9x4hbc-python3.14-pyexcel-xls-0.7.1 \
  /nix/store/iq9ynhqplclsclh290issfhsgr4pk8b0-python3.14-beets-2.14.1 \
  /nix/store/sxng4zbyi3054mpxxsvx3xnpl52zsrdr-python3.13-beets-2.14.1-dist \
  /nix/store/rvyrhaksb9mwqhdzsn75d8m3bmfwrv6w-python3.13-pyexcel-xls-0.7.1 \
  /nix/store/b8gdxba07hql5hqrhh3m0cdf0nm8g5pi-fahrplan-1.1.2 \
  /nix/store/sj99pv3iyina3mpy4r7iiyvk2n8qq3qg-python3.13-igraph-1.0.0-dist \
  /nix/store/n9xpqb6y8kjmi5lyax7rzjp7k71i8c6z-python3.14-beets-alternatives-0.14.5 \
  /nix/store/252b5a84jkl00m3x00rmbs4r0zp35wf0-python3.14-beets-2.14.1 \
  /nix/store/8gkab2ryj25hb4mvmx4fc0mdlr6484fc-python3.14-comicapi-3.2.0-dist \
  /nix/store/vc6fliij42k81h6sr210c7ysp73fvpdd-python3.13-beets-2.14.1-dist \
  /nix/store/fb11avxxrldb8jqxg2wfxyq2v39cxp1v-esphome-device-builder-1.24.0-dist \
  /nix/store/yqy7y26zk8w966aab5igi30afd8l4j6g-python3.14-py7zr-1.1.3-dist \
  /nix/store/0g0gvc9knfvkad3ynafvpzfypalnm7md-gamma-launcher-3.1 \
  /nix/store/nxdjiyywbdkm56lbgzchzmf6ihv9nnc8-python3.13-texttable-1.7.2-dist \
  /nix/store/k12f04nwb4pi2kqm0d2jx2a9hw9bbn8v-python3.14-pyexcel-0.7.6 \
  /nix/store/5vv9nz7sib6iic5yqqvn8s26j0q50k6p-calibre-web-0.6.27-dist \
  /nix/store/9zgj3h67l7b2wna6vr6xzyi9klq8a7y4-python3.13-skytemple-files-1.8.5-dist \
  /nix/store/qawbyh4hkb2hzx9di08lxnx6vdzg784k-python3.14-pyexcel-ods-0.6.0 \
  /nix/store/7dmbwspr68102llmpfxbrsr9f0b0h2qj-python3.13-comicapi-3.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mydz8kcffwxh10ipkb4zm0wxr2zcmr91-python3.13-leidenalg-0.12.0-dist \
  /nix/store/laas9mxm6yxsdhd6wgjq1ik3j8rkhyp0-supergee-0-unstable-2023-11-21 \
  /nix/store/i4qb1689kadsh9pa82rrix6jz5swgmgb-python3.14-beets-2.14.1-dist \
  /nix/store/kqn739nbwvbrgzlvrdvahj0aq96ck19z-python3.13-textnets-0.10.5-dist \
  /nix/store/akp1s56f0mzmhp00lgwkfb0j8z69p1i9-python3.14-beets-alternatives-0.14.5 \
  /nix/store/dlm83fnqd4rx1dvyips0an7aa32gjip7-python3.13-comicapi-3.2.0-dist \
  /nix/store/r5qrxshlnmvczj2av0ldm2hmlgqyi5p3-python3.14-textnets-0.10.5-dist \
  /nix/store/lqk314cln20dlscbb64zz537p2q4l9jr-python3.13-igraph-1.0.0 \
  /nix/store/731y5sirnci6mrzzwygvd3zy2ql3zf14-python3.14-explorerscript-0.2.4 \
  /nix/store/rg6whmfanr59y8pkzz455dinfnk2477d-python3.14-igraph-1.0.0-dist \
  /nix/store/5lcdks2crb0b5jq31lid9ypkk47jfr21-python3.14-beets-2.14.1 \
  /nix/store/xmf0f5az9023s6lfg105p09bh6c5dpnq-python3.13-kmapper-2.1.0-dist \
  /nix/store/snw8l5ny040viwpkdsk4ysbc80kns5yb-gamma-launcher-3.1 \
  /nix/store/aismz58759zqlbm120i07v3cnj8mdzbf-python3.14-pyexcel-xls-0.7.1 \
  /nix/store/gj9zvl1yyij4byv102klf6p06cnx71a8-python3.13-pyexcel-xls-0.7.1 \
  /nix/store/iz7yjv8wblx7j50v9q53c0sc3xcv5w5v-vcsi-7.0.16 \
  /nix/store/qhs80qb8vq8hqm3iv8d28ihwxbl6399m-python3.13-pyexcel-ods-0.6.0-dist \
  /nix/store/5jnc5sjaai693im67m9my2chmi6jfs78-python3.14-texttable-1.7.2-dist \
  /nix/store/4x45y84xzfsg9qmspywbgnkrph1kw6zv-esphome-device-builder-1.24.0 \
  /nix/store/icjh7ni5q32n9y7rbs5k3cmrn2njlhna-python3.13-pyexcel-0.7.6 \
  /nix/store/0sqxqd4n28lfg3832hqpmh3hfmi8aylv-python3.13-graphtage-0.3.1 \
  /nix/store/n3gbcacczm80yzwk9ljyqar9zakcm9b4-python3.14-pyexcel-0.7.6-dist \
  /nix/store/4lf9kzgzjpsr7d608zkh2ybh7dwnvm0n-python3.13-iplotx-1.7.1 \
  /nix/store/lnc5m76qxmsfam13x10xh0xp0hfnmplm-aqtinstall-3.3.0-dist \
  /nix/store/ckmyycy5ryg13jk26f1syigarxc1c5dm-redlist-0-unstable-2026-01-30-dist \
  /nix/store/qsanjr7m99fxr4rfsd8zrw509hiqipri-flatten-references-graph-0.1.0-dist \
  /nix/store/7gk4qig6n52k77snd8xjc8m98hwmq6aj-dumpyara-1.1.0-dist \
  /nix/store/w63mnvld3xisaa3h1lflg4xzv3p2kb9q-python3.14-iplotx-1.7.1 \
  /nix/store/yn6l2zj2inpx45rfgka7lkv3mwbx0qsq-python3.13-beets-2.14.1-dist \
  /nix/store/kjmr7b97igagcpdvn0528m5swhjirng0-aqtinstall-3.3.0 \
  /nix/store/q3d3wr019m1pcpdnv9scawncliy0x19l-mktxp-2.1.0-dist \
  /nix/store/6v2gy9w3acpwpd6nxil1xhrlxav4ahan-python3.14-igraph-1.0.0 \
  /nix/store/3j8fqfl9i6hbfkyimxrshcsfiippjj3f-calibre-web-0.6.27-dist \
  /nix/store/a3isip79y390340yzlv36dv5v134ars9-python3.14-beets-importreplace-0.3-dist \
  /nix/store/ckh4xzmh846q4xbv94mcvg4iqk43hvf5-python3.13-skytemple-dtef-1.8.0-dist \
  /nix/store/3qf93cblsb7grv8q3vh4vgbkdqax9r78-python3.14-skytemple-dtef-1.8.0 \
  /nix/store/afbi5l1wr1513xdnq6yqwmq4g3izy5yi-python3.14-skytemple-files-1.8.5 \
  /nix/store/6hpmhj0yasfm8w5f2lx2yc42q07lziq4-python3.14-skytemple-ssb-debugger-1.8.3 \
  /nix/store/56nsb9arbchnprgiyr4i1sd31lgpyg76-crosspatch-1.1.5 \
  /nix/store/59gj4dfgz0qbslr5sprsxwal1r2pwpvh-esphome-device-builder-1.24.0-dist \
  /nix/store/sikl0xiy2k3vr4phm5wxh1w7xyjd5dg2-python3.14-beets-2.14.1-dist \
  /nix/store/hj6a6sq2y46mz97wpx5pwyg8j0c2fhs4-dumpyara-1.1.0 \
  /nix/store/hjly5al8v5laxj1ffglbfmx1bk54gyq4-python3.14-beets-alternatives-0.14.5-dist \
  /nix/store/7nydvg7bcvny7c9bj4p214mp8dcylnc8-python3.13-skytemple-dtef-1.8.0 \
  /nix/store/a81xk28i68vdd0scclip15diipi26qhw-python3.14-py7zr-1.1.3 \
  /nix/store/ar65bpwy058cbpcdv2mn53s3dzjayd4x-python3.14-skytemple-dtef-1.8.0-dist \
  /nix/store/6ww6adiq4y6kwq79192g3yfp4q4skxsj-python3.14-skytemple-ssb-debugger-1.8.3-dist \
  /nix/store/8iqgfph8ss129hqwhswp8gapsnfgq274-python3.13-beets-2.14.1 \
  /nix/store/az8pjnjq45663x8j92jya864mb5am2vr-python3.14-beetcamp-0.24.3 \
  /nix/store/vg5zanrw8wrkkqvy57x7hn0nif2slpdf-python3.14-comicapi-3.2.0 \
  /nix/store/x2hri6g0vd7ghfgfpvppfn0zcwnzix1w-aurral-2.10.0 \
  /nix/store/6v9vyrg925fbv71lvqd6agrsxsk0ydk5-python3.13-graphtage-0.3.1-dist \
  /nix/store/hdyas6hpw7gnhkfl7i8cw7gmj3rwf03s-python3.13-beetcamp-0.24.3 \
  /nix/store/r5gvv5afjlamdxxdw19c64hfdf9h700p-python3.13-pyexcel-xls-0.7.1-dist \
  /nix/store/zvc0fqizilijgzz1z77ps1rcpbmdh29n-fahrplan-1.1.2-dist \
  /nix/store/jkagpalyszmqz7w39nq3gw291k9ycpgl-python3.14-textnets-0.10.5 \
  /nix/store/zgqx64yfsa1j0ikn58n4s0df2ym4l56j-vcsi-7.0.16-dist \
  /nix/store/z9s91r43n18mgrgfrbw31jhnbwjl6s0i-python3.14-beets-2.14.1-dist \
  /nix/store/cymclxnh8b4yz3lsrbnbnvi5jm1r92a0-python3.14-comicapi-3.2.0-dist \
  /nix/store/2rzmfhyps7lgyzd65fc2i2di09n2kgvy-python3.14-pyexcel-0.7.6 \
  /nix/store/yq2kk0rviv837mnw4fpqpaq8kwwvsvz5-python3.14-texttable-1.7.2 \
  /nix/store/nlkxsb7x3xl8000dd0c7yyhwyizbzdyd-python3.13-leidenalg-0.12.0 \
  /nix/store/qxbgdba6mh20b1200dkpniqgind9ip58-python3.14-beets-ytimport-1.13.0-dist \
  /nix/store/aglkck56g9wmvlvq23zav1jcnx9qkw3l-python3.14-py7zr-1.1.3 \
  /nix/store/xaglsqbs1h6vja69nvqqb1clgnylks73-python3.13-fickling-0.1.12 \
  /nix/store/2g90g5310jgvz6hiy60sp68f7n0qn4pw-python3.14-graphtage-0.3.1-dist \
  /nix/store/nwx1kd07swq2xnjbaxcq0f3ncm4lrjxp-python3.13-beetcamp-0.24.3-dist \
  /nix/store/2db9732qa9q1d5yam2w1ml86jwziibm3-python3.14-explorerscript-0.2.4-dist \
  /nix/store/mrbgswzi2z886zkwm3kmn2hxxipchd14-calibre-web-0.6.27 \
  /nix/store/kdyvf89z8drnd4a4ibd6j9d1b12pjjci-esphome-2026.9.1-dist \
  /nix/store/wg78fx1lfdqznmdzww6ivml5yklfynka-python3.14-beets-2.14.1 \
  /nix/store/96b7qjfr3sr73zkv5fv840ghd9ds0j3n-python3.13-beets-audible-1.6.0-dist \
  /nix/store/98fz8bcxps6fw3vqxfz21h418hy9znzk-fahrplan-1.1.2 \
  /nix/store/m4mj15q73bv2nxrx6m69az2bpb78h6qz-python3.13-py7zr-1.1.3 \
  /nix/store/41n4qbj46zy2f74a0yia692nsf78n49x-skytemple-1.8.4 \
  /nix/store/18cp187j4hvdfk6nfp3nbvdgcn89wvrc-python3.14-skytemple-files-1.8.5-dist \
  /nix/store/49hf92wxh908wz661gci4rnknc99xksc-python3.13-explorerscript-0.2.4-dist \
  /nix/store/d81aajccxq88xm415ay0ckjc3ip3s7jz-python3.13-kmapper-2.1.0 \
  /nix/store/f2718indb5iv98cc0xsn7bx3ckylrfb0-python3.13-energyflow-1.4.0-dist \
  /nix/store/5c2src23wizwxv82h297r2aypqz6k65a-python3.14-graphtage-0.3.1 \
  /nix/store/di7zpq5hy06db8b3njgnq5db01yfj3js-python3.13-texttable-1.7.2-dist \
  /nix/store/rk373g6p1hjy3g0k2w1i0zn2xi0zzzcb-python3.14-pyexcel-ods-0.6.0-dist \
  /nix/store/mn91gxdfc4a4cmjj0abr5z5lcsq121yy-python3.14-fickling-0.1.12-dist \
  /nix/store/rp8binqn3v9jikpp46l2pffp7wlr5yjx-gamma-launcher-3.1-dist \
  /nix/store/q9wfyvvq956mi0gg69mr666mb6pc898g-python3.14-pyexcel-xls-0.7.1-dist \
  /nix/store/lkjsz2iqlgfkbgjf4vwrdng6ahd4d336-python3.14-beetcamp-0.24.3-dist \
  /nix/store/6s3l9k0n0l718994pzqzmawi52j6cq43-python3.14-beets-2.14.1 \
  /nix/store/4s87z6j1rs0w9ff9pwbdq6c46j3bnsfv-python3.13-iplotx-1.7.1-dist \
  /nix/store/am8pnanfspxd1j53hmxzs97yc4ibq24g-python3.13-texttable-1.7.2 \
  /nix/store/n6lcp17mnshyv43wyc3qxwg356n35mb7-python3.14-kmapper-2.1.0-dist \
  /nix/store/1hax9bq4j00n6qia7pr9f9f49mn1d7jv-python3.13-igraph-1.0.0-dist \
  /nix/store/ipaas5pdjh8w8q75yql71678g28v23dv-python3.14-beets-ytimport-1.13.0 \
  /nix/store/cgpc0xxqbncv205q64blmvk4hfrprsh1-python3.13-textnets-0.10.5 \
  /nix/store/1qdpal4z6j742q0zlb3vxfcmp4dh9acf-python3.14-py7zr-1.1.3-dist \
  /nix/store/v0jsrqir97v7a4k7bm7pwj7860ynjmfg-python3.13-beets-alternatives-0.14.5-dist \
  /nix/store/wyqfspi8s82pdjmmgy5m4mls4ic0syb4-python3.14-beets-importreplace-0.3 \
  /nix/store/8k2g0p7cxbj04rysq8na8b867x1qdi7c-python3.14-beets-audible-1.6.0 \
  /nix/store/hsf9hsni4s6hd4z1m47d5av7z304ywqv-python3.13-beets-ytimport-1.13.0 \
  /nix/store/zsxn736liigy0ly9zl6bzbplmr1aia7n-python3.13-skytemple-ssb-debugger-1.8.3 \
  /nix/store/mrhnxv993i7gb5zzn5fjadx65yw06fy0-python3.14-fickling-0.1.12 \
  /nix/store/b2g4cnz0zh9kwafbrmb24fv8zxsjm9pg-python3.13-beets-ytimport-1.13.0-dist \
  /nix/store/hq9c34xpyk50jswc6xzbs1plr0k0knvg-python3.13-py7zr-1.1.3-dist \
  /nix/store/x38v388rivmawwgy7ym1bvi3ccflsb9f-python3.13-beets-audible-1.6.0 \
  /nix/store/005p60qvzxl9q7g6qb51gfbfdr6lb66g-python3.13-skytemple-files-1.8.5 \
  /nix/store/y75s3pv1v9yzl1dkx5g4ca9xgrc0qc08-python3.14-beets-2.14.1 \
  /nix/store/8dhpl5rzvvhkkjnbcvq0pl63zd09dcbi-python3.14-beets-2.14.1-dist \
  /nix/store/hh7g5cfqymjsfbzpqxmqczhvfvvkambk-python3.13-beets-importreplace-0.3 \
  /nix/store/bhlwxjf0jnifhgcyfhf8fvq1iawwrvm0-python3.14-pyexcel-ods-0.6.0 \
  /nix/store/sld2xrswmij502dd0frqwwka52spsaas-redlist-0-unstable-2026-01-30 \
  /nix/store/njamlypmp8xkc6aqfbbrf4igwa6yicnn-python3.13-explorerscript-0.2.4 \
  /nix/store/qwjw1y7z2wx59zijsdy0pwabx2bngmy8-python3.13-beets-2.14.1 \
  /nix/store/4y4d20w4ja4sl0m2czyzk2gipk6sgjnk-python3.14-kmapper-2.1.0 \
  /nix/store/4kvxbl71qcm5isccdwh7fqd10xf252nn-python3.13-beets-alternatives-0.14.5 \
  /nix/store/kx692dj3bjw435nkg1gqy3zg495fmj5k-python3.14-py7zr-1.1.3-dist \
  /nix/store/pw6nwck428h3x1lvrdp07iwmv260gpag-python3.13-energyflow-1.4.0 \
  /nix/store/45ifwyqc305lvckvq41rz5iml2fgpc55-flatten-references-graph-0.1.0 \
  /nix/store/pdc47zkqf8wxj2pp8wg31xkga2yi4m69-python3.13-pyexcel-ods-0.6.0 \
  /nix/store/zlglykj0gsza511z60vw2hj2pih207y8-skytemple-1.8.4-dist \
  /nix/store/l73z9hxc2cpc36b2il6q7mkwn5v17ag4-mktxp-2.1.0 \
  /nix/store/j6grm32gsbsg42b3v3c1bfb2qvym7k08-python3.13-beets-importreplace-0.3-dist \
  /nix/store/lhyy246j5r47ivlhbvqg3j3r93frq0bx-python3.14-leidenalg-0.12.0-dist \
  /nix/store/g0w0hvqin205f5c9zifjr4653bbaglyd-python3.13-beets-2.14.1-dist \
  /nix/store/2zkx7k9czadbvrlrg00psl96bfcd7pwn-python3.14-leidenalg-0.12.0 \
  /nix/store/r456lx8z5aapalvnlrfl83rqc1c5vwrz-python3.13-pyexcel-0.7.6-dist \
  /nix/store/ra4fgp0hvqk07gqdnsqwd5mz938dqis1-python3.13-skytemple-files-1.8.5-dist \
  /nix/store/4ymf7knxiqy0vb084b1dpajadm5khfz7-python3.13-fickling-0.1.12-dist \
  /nix/store/fsrs1nxzfpsa8z1yxr0hl4b1lgbwpfbj-python3.14-beets-audible-1.6.0-dist \
  /nix/store/4k614jrvavgr0ca50x7apl5a43lys1rk-python3.13-comicapi-3.2.0 \
  /nix/store/7h2x5b9g8xy3hyj1g7qpcbkh4b5sk87l-esphome-2026.9.1 \
  /nix/store/2ynwfdd44fidj957kvpmpwdp4mqvfvqm-python3.14-iplotx-1.7.1-dist \
  /nix/store/lwlx4ybz4kxxpcd7lramcci8lxlrg9aa-python3.13-skytemple-ssb-debugger-1.8.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/864m818lvcjaivnvrmlnzzj7x2aqn3p4-fahrplan-1.1.2-dist \
  /nix/store/vpy6xcsjpkrhran8zbz7njlpdi0pjnhi-python3.13-iplotx-1.7.1-dist \
  /nix/store/jsczy4x908y2gisjz5dn1pg7q2dddjz8-python3.14-igraph-1.0.0-dist \
  /nix/store/9v2lvas6wbny1fj7fcx0nqwif2hlyh9c-python3.14-pyexcel-ods-0.6.0 \
  /nix/store/4046x15lii9wkm928xa9krmca2f4rgld-python3.14-pyexcel-ods-0.6.0-dist \
  /nix/store/ralk3fwxc1jdgi7jvkmn1fc7wlp6qp6d-python3.13-iplotx-1.7.1 \
  /nix/store/2gxm7k6b2jwl6xhfmlybj44n6kqlgmki-python3.14-scikit-tda-1.1.1-dist \
  /nix/store/jqjq7qyz0wwsdxggr1il66nx2nxmjkj0-python3.13-leidenalg-0.12.0-dist \
  /nix/store/228dkvfjc4dgnhzgy6k0p6cgkyg0h69k-python3.14-leidenalg-0.12.0 \
  /nix/store/00yz144rvwfji3gw0s8j920j8a27s2h7-flatten-references-graph-0.1.0-dist \
  /nix/store/wwdzm4r51vhc3dpfc282n3l15p8dxlrr-python3.13-explorerscript-0.2.4-dist \
  /nix/store/pmxv8q2scdabl0x1di5b16xph5an88ba-python3.14-leidenalg-0.12.0-dist \
  /nix/store/9afys6pw55m4h8ghb5sjgvx75fkp1xr3-python3.14-iplotx-1.7.1 \
  /nix/store/yrwhjdywkhkw0znxn0rb8cf35s1p630c-python3.13-pyexcel-ods-0.6.0-dist \
  /nix/store/2y26zdydzsa28cwpwmp1dcyvpz1b098k-python3.14-kmapper-2.1.0-dist \
  /nix/store/mdm8gz4bx86ri6wqczizsw0a40mpzjq8-python3.13-igraph-1.0.0 \
  /nix/store/djr3qpgnrxx1977gd484yhfkqg6pcf0z-flatten-references-graph-0.1.0 \
  /nix/store/mhamn2v0lxh0vxmh6vjz37z66bj59kl5-python3.13-leidenalg-0.12.0 \
  /nix/store/bhp8z19vvv32za9q8ipw09xgmb9p3q9r-python3.14-pyexcel-0.7.6-dist \
  /nix/store/i66gs2g31f9jgfw4pbwf4lsr97ai12y5-python3.13-textnets-0.10.5 \
  /nix/store/r30jvy92y2pawb9yfvhpq15610mvpbmy-python3.14-igraph-1.0.0 \
  /nix/store/8fc8yjpg1sznni20zwzsq00zlghdz0yw-python3.13-pyexcel-ods-0.6.0 \
  /nix/store/m7vgr3jvklvmr41bbgbwd9m29h3gbc5l-python3.13-igraph-1.0.0-dist \
  /nix/store/5yq1q6dm1qs5zwcdr3qnkd65k4z8h5gp-python3.14-iplotx-1.7.1-dist \
  /nix/store/7m65b03d6vg2jgvk0csrb5i8w5sfxbpy-python3.13-scikit-tda-1.1.1 \
  /nix/store/ny6s51aphkz29m6r1yfqpnl440vpxba9-python3.14-textnets-0.10.5-dist \
  /nix/store/6kz4zn5siagrjn7hngb3xiaan6vryhwi-python3.13-textnets-0.10.5-dist \
  /nix/store/imsv59i8z3g1fghfdv8273qlcq76jaq8-python3.13-pyexcel-xls-0.7.1-dist \
  /nix/store/bnss0k4cbx9zq299wp5pichf0ncjh4fa-python3.14-texttable-1.7.2-dist \
  /nix/store/ci6w0mk8ph2ilwrjf087lbbik6njd1ps-python3.14-texttable-1.7.2 \
  /nix/store/liqi9c1rs1n21l0a28x3ab2d8a3kniys-python3.13-kmapper-2.1.0-dist \
  /nix/store/n4g2nys3wjcpjm2mjgla3sarwr8g6gma-python3.13-pyexcel-xls-0.7.1 \
  /nix/store/dqzid5blwz90lp17vpgjp93nzm6h1p01-python3.13-pyexcel-0.7.6-dist \
  /nix/store/fa6abb39jm3lx7sn7yj37cqgcpzbaqvw-python3.13-texttable-1.7.2-dist \
  /nix/store/8cdcbx1fk26l9r538b8ngic55pcqg8sr-python3.14-explorerscript-0.2.4-dist \
  /nix/store/5xpr2hwkc5sw728nk8vp5lrjqy0wpjzw-python3.13-energyflow-1.4.0 \
  /nix/store/5m3kjinbs1vfsviq5abjb0fzbrgq97ab-python3.13-explorerscript-0.2.4 \
  /nix/store/wj6z1vj4bfdz5zhz4n3ywmrn7qh71czp-python3.14-pyexcel-0.7.6 \
  /nix/store/b35dqzdgvzk1lgvz9hsspd360hqga2vx-vcsi-7.0.16 \
  /nix/store/rd8xi22fqf7pn6i0k1zxifwckz93qdw4-fahrplan-1.1.2 \
  /nix/store/is6xixi5ygqiknyfy2n8f8ia2mkyslpm-python3.14-kmapper-2.1.0 \
  /nix/store/vq9n73i54icxqfrg8gw6ar4c29v2j2kp-vcsi-7.0.16-dist \
  /nix/store/jxx90a1ngb6n0rrsrinynyj7v3k4ch69-python3.14-explorerscript-0.2.4 \
  /nix/store/aa864xnmiwhh3vc3nj8hz84gz28pa0r5-python3.13-energyflow-1.4.0-dist \
  /nix/store/w35aqpz5vxczc3j1xd56q9kynl9zgxwc-python3.14-scikit-tda-1.1.1 \
  /nix/store/fqr1l4j16na4vfgjzm8ym5vsjspykdq9-python3.14-pyexcel-xls-0.7.1-dist \
  /nix/store/a3pkyy4pzkm68h8d9s3caf2xxbmv52ls-python3.13-scikit-tda-1.1.1-dist \
  /nix/store/xgr9j4scc13d96z4lwgdr56a964pnmbz-python3.14-textnets-0.10.5 \
  /nix/store/dz0pwc4ircsgcpkaxz8vlj3bx9hvvavf-python3.13-texttable-1.7.2 \
  /nix/store/y2lvgnyvm266rwxjiyp626xc0qdili8w-python3.13-pyexcel-0.7.6 \
  /nix/store/ainz7mzgv5aygsf37jbhh7pdqm9nwhgh-python3.14-pyexcel-xls-0.7.1 \
  /nix/store/77bi41h8yl0nynf8flhy7x9lkr96njs8-python3.13-kmapper-2.1.0
```
---
### `x86_64-linux`

  :x: 3 packages failed to build:

- checkov
- python313Packages.rbtools
- python314Packages.rbtools

  :white_check_mark: 69 packages built:

- aqtinstall
- beets-minimal
- calibre-web
- beets
- aurral
- dumpyara
- crosspatch
- fahrplan
- flatten-references-graph
- gamma-launcher
- mktxp
- py7zr
- esphome
- python313Packages.beets
- python313Packages.beets-alternatives
- python313Packages.beets-audible
- python313Packages.beets-importreplace
- python313Packages.beets-minimal
- python313Packages.beetcamp
- python313Packages.comicapi
- python313Packages.energyflow
- python313Packages.explorerscript
- python313Packages.beets-ytimport
- python313Packages.fickling
- python313Packages.igraph
- python313Packages.graphtage
- python313Packages.iplotx
- python313Packages.leidenalg
- python313Packages.py7zr
- python313Packages.pyexcel
- python313Packages.pyexcel-ods
- python313Packages.pyexcel-xls
- python313Packages.scikit-tda
- python313Packages.kmapper
- python313Packages.skytemple-files
- python313Packages.skytemple-dtef
- python313Packages.skytemple-ssb-debugger
- python313Packages.texttable
- python314Packages.beetcamp
- python314Packages.beets
- python314Packages.beets-alternatives
- python314Packages.beets-audible
- python314Packages.beets-importreplace
- python314Packages.beets-minimal
- python314Packages.beets-ytimport
- python314Packages.comicapi
- python314Packages.explorerscript
- python314Packages.fickling
- python314Packages.graphtage
- python314Packages.igraph
- python314Packages.iplotx
- esphome-device-builder
- python314Packages.kmapper
- python314Packages.py7zr
- python314Packages.pyexcel
- python314Packages.pyexcel-ods
- python314Packages.pyexcel-xls
- python314Packages.leidenalg
- python314Packages.scikit-tda
- python314Packages.skytemple-files
- python314Packages.skytemple-dtef
- python314Packages.skytemple-ssb-debugger
- python314Packages.texttable
- redlist
- skytemple
- supergee
- vcsi
- python313Packages.textnets
- python314Packages.textnets

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- checkov
- python313Packages.rbtools
- python314Packages.rbtools

  :white_check_mark: 67 packages built:

- aqtinstall
- beets-minimal
- beets
- calibre-web
- aurral
- dumpyara
- crosspatch
- fahrplan
- flatten-references-graph
- gamma-launcher
- mktxp
- py7zr
- esphome
- python313Packages.beetcamp
- python313Packages.beets-alternatives
- python313Packages.beets-audible
- python313Packages.beets-importreplace
- python313Packages.beets-minimal
- python313Packages.beets
- python313Packages.comicapi
- python313Packages.beets-ytimport
- python313Packages.explorerscript
- python313Packages.energyflow
- python313Packages.fickling
- python313Packages.igraph
- python313Packages.graphtage
- python313Packages.kmapper
- python313Packages.leidenalg
- python313Packages.py7zr
- python313Packages.pyexcel
- python313Packages.pyexcel-ods
- python313Packages.pyexcel-xls
- python313Packages.iplotx
- python313Packages.skytemple-files
- python313Packages.skytemple-dtef
- python313Packages.skytemple-ssb-debugger
- python313Packages.texttable
- python314Packages.beetcamp
- python314Packages.beets
- python314Packages.beets-alternatives
- python314Packages.beets-audible
- python314Packages.beets-importreplace
- python314Packages.beets-minimal
- esphome-device-builder
- python314Packages.comicapi
- python314Packages.beets-ytimport
- python314Packages.fickling
- python314Packages.graphtage
- python314Packages.igraph
- python314Packages.iplotx
- python314Packages.kmapper
- python314Packages.leidenalg
- python314Packages.py7zr
- python314Packages.pyexcel
- python314Packages.pyexcel-ods
- python314Packages.pyexcel-xls
- python314Packages.skytemple-dtef
- python314Packages.skytemple-files
- python314Packages.skytemple-ssb-debugger
- python314Packages.explorerscript
- python314Packages.texttable
- python313Packages.textnets
- redlist
- supergee
- vcsi
- skytemple
- python314Packages.textnets

---
### `aarch64-darwin` (sandbox = true)

  :x: 33 packages failed to build:

- aqtinstall
- beets
- beets-minimal
- calibre-web
- checkov
- esphome
- esphome-device-builder
- py7zr
- python313Packages.beetcamp
- python313Packages.beets
- python313Packages.beets-alternatives
- python313Packages.beets-audible
- python313Packages.beets-importreplace
- python313Packages.beets-minimal
- python313Packages.beets-ytimport
- python313Packages.comicapi
- python313Packages.fickling
- python313Packages.graphtage
- python313Packages.py7zr
- python313Packages.rbtools
- python314Packages.beetcamp
- python314Packages.beets
- python314Packages.beets-alternatives
- python314Packages.beets-audible
- python314Packages.beets-importreplace
- python314Packages.beets-minimal
- python314Packages.beets-ytimport
- python314Packages.comicapi
- python314Packages.fickling
- python314Packages.graphtage
- python314Packages.py7zr
- python314Packages.rbtools
- redlist

  :white_check_mark: 26 packages built:

- fahrplan
- flatten-references-graph
- python313Packages.energyflow
- python313Packages.explorerscript
- python313Packages.igraph
- python313Packages.iplotx
- python313Packages.kmapper
- python313Packages.leidenalg
- python313Packages.pyexcel
- python313Packages.pyexcel-ods
- python313Packages.pyexcel-xls
- python313Packages.scikit-tda
- python313Packages.textnets
- python313Packages.texttable
- python314Packages.explorerscript
- python314Packages.igraph
- python314Packages.iplotx
- python314Packages.kmapper
- python314Packages.leidenalg
- python314Packages.pyexcel
- python314Packages.pyexcel-ods
- python314Packages.pyexcel-xls
- python314Packages.scikit-tda
- python314Packages.textnets
- python314Packages.texttable
- vcsi
