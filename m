From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyreadstat: 1.3.5 -> 1.3.9
Date: Sat, 31 Oct 2026 08:59:31 +0000
Message-ID: <553462.c6541430014@nixpkgs.nixlore.dev>
In-Reply-To: <553462@nixpkgs.nixlore.dev>
References: <553462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553462#issuecomment-6541430014
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031085931.hEDOirRJhz8GBPaJGUtR1z1HaLe2LhNmlcpynU1tisA@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 553462`
Commit: [`c9277006a3fb8f97ff869a7580449e0847a0ed6f`](https://github.com/NixOS/nixpkgs/commit/c9277006a3fb8f97ff869a7580449e0847a0ed6f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c9277006a3fb8f97ff869a7580449e0847a0ed6f..pull/553462/head))
Merge: [`91e045dd9ee0baab42c98cd73c121125ea8ea15c`](https://github.com/NixOS/nixpkgs/commit/91e045dd9ee0baab42c98cd73c121125ea8ea15c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41175693201/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/idjq1ir79i9bprrhkqw4lpb7layrz3bd-python3.13-dm-sonnet-2.0.2-dist \
  /nix/store/2lyr06xbs0dmk208m7h0f6rimx3mcfcz-python3.13-unstructured-inference-1.1.7-dist \
  /nix/store/ff9yl13ky3ic71mbvpcy72plhpz401qd-python3.14-pyreadstat-1.3.7-dist \
  /nix/store/8gvw4qy2hp2cpqf3k7i8spjc0ccswwdx-python3.13-tensorflow-datasets-4.9.10 \
  /nix/store/mw5nipdppdph36rnfrjx7hcamhbxhg2f-python3.13-pandantic-1.0.1 \
  /nix/store/6varapj4jkfd85a5cx66di5q26pqcimp-unstructured-api-0.1.2 \
  /nix/store/7rhwc5vyhg8r5s6dckg8pj4nk4b16mk6-python3.14-markitdown-0.1.8-dist \
  /nix/store/hkd066yixd5cd3d9rsq9hywpm9sz8zlh-tocpdf-0.3.9-dist \
  /nix/store/i90cyimj85dgk5x27nw7vv0ssmjbhxdx-python3.13-pdfplumber-0.11.10-dist \
  /nix/store/aval55y77amf0zqhv7zzksci72xcbx88-python3.14-unstructured-inference-1.1.7 \
  /nix/store/dnydxfj9glyyn87lxr5xkln716vqj3z6-python3.14-pandera-0.33.1 \
  /nix/store/2258ika906nyv9hiczd8a9jkfv813ig6-python3.14-meshtastic-2.7.11 \
  /nix/store/9wjqx3xbqfpbla71psqvlfs47slxb5kj-python3.13-dm-sonnet-2.0.2 \
  /nix/store/iamj69zfxxmxh7gr50kaxdy3fsggbh2b-python3.13-markitdown-0.1.8-dist \
  /nix/store/bw38ikxla3dky61vpdk4klihnyj7g1bk-python3.14-pandantic-1.0.1-dist \
  /nix/store/indls68yar39z0dzdrlrdj7p5ab4snjw-python3.13-layoutparser-0.3.4-dist \
  /nix/store/5zycm28vhrxv1ix582wy4qvjzvm94wd6-python3.13-markitdown-0.1.8 \
  /nix/store/ak4hmsxrx4mxc5fbdl3psbms64mvlqsg-python3.13-unstructured-inference-1.1.7 \
  /nix/store/c7rb4cb5l8xjpcinxkb00pjs19q0hqk0-contact-1.7.2 \
  /nix/store/ijf2nnvxp3wql9whaknl6vx094vn2n76-python3.14-meshtastic-2.7.11-dist \
  /nix/store/k2k433zp7s4r2k42fwx984dlg8lygg49-python3.14-meshtastic-2.7.11-dist \
  /nix/store/6yym1i3xhijlf8nq266lvzri0y7nzhsa-python3.13-mlcroissant-1.1.0-dist \
  /nix/store/vymjq4y3vb3rjjj49yl6vgcdfanwjk8m-aclpubcheck-0.1-unstable-2026-09-11 \
  /nix/store/8lzfmc806r1db9dqii5is0q5syrd443p-contact-1.7.2-dist \
  /nix/store/y2f1fb3vvkxnya86a0ndy2hm4646xiyl-python3.14-meshtastic-2.7.11 \
  /nix/store/b58br5g5wrxz0121kfcj8q63i3jiws1m-python3.14-pandera-0.33.1 \
  /nix/store/pkjslhy0fdz2v0bmf8hpl5fkb0gcbb57-python3.13-mlcroissant-1.1.0 \
  /nix/store/kcspijycl84qlrrdsbqq5xs6rwp7apn4-python3.14-markitdown-0.1.8-dist \
  /nix/store/rf7nj4h1w69gy45rmi1vay1c29400yr2-python3.14-layoutparser-0.3.4 \
  /nix/store/nf9vp5v3ca2269wfi9482iblc098kk70-python3.13-layoutparser-0.3.4 \
  /nix/store/qzsac82i619frrqd0i9w2agwjrj1vrrl-convertx-0.20.0 \
  /nix/store/ciw6bqq2ldybvhrj3i0r2y8sf5w95s5a-python3.14-markitdown-0.1.8 \
  /nix/store/k2gd91yq27pkd19cswjxd0wv82pzj4wd-python3.14-pdfplumber-0.11.10-dist \
  /nix/store/bf39d6ynmm7cw6k87d7vgqwnl6jscx45-python3.14-unstructured-inference-1.1.7-dist \
  /nix/store/r3w8m932zxcmpjmz1lq54g11ciwxf078-python3.14-layoutparser-0.3.4-dist \
  /nix/store/0hkwyxdgjjk43m10x1bvpcrprpl1kbrl-markitdown-mcp-0.1.8 \
  /nix/store/g3gs9j6rnfr2gd0sacccp8p2qd64jnxp-python3.13-pyreadstat-1.3.7-dist \
  /nix/store/jdrx2pl1cpllg0kam8wym2vxlzzpz4v9-python3.14-pandera-0.33.1-dist \
  /nix/store/pf9ah4cw0pywh6zw6hs13z2fva4ws3gy-python3.14-markitdown-0.1.8 \
  /nix/store/mmcq222jmsfyp5i255cs6a61ygrim8b6-python3.14-pdfplumber-0.11.10 \
  /nix/store/dv5svww19ghqyc4dhj4zj0jrpdzadrlj-tocpdf-0.3.9 \
  /nix/store/zjksyq68hjjs2la9n8hbiihlsphckiw9-python3.13-meshtastic-2.7.11 \
  /nix/store/hi12s5cp1m26h3s5av9xr9gzmnar44wi-markitdown-mcp-0.1.8-dist \
  /nix/store/9wjnl5w0i59vh4yxydv9i554c6q9rpig-alpaca-9.2.5 \
  /nix/store/22nddqza9jbm63h966xl2rq2q039n1sv-python3.13-clu-0.0.12 \
  /nix/store/03j52rp6cdzbiw8m28ggkj96fwvarrfj-python3.14-mlcroissant-1.1.0 \
  /nix/store/rnccymnp4q9z86ldz45raxxxg9zi0a48-python3.13-pandera-0.33.1 \
  /nix/store/d6m20n8kjbdpnizw9wwhxk86dpnl1drm-python3.14-mlcroissant-1.1.0-dist \
  /nix/store/40bq8g5a758a00mqc3ki33s94nk8akpm-python3.14-pyreadstat-1.3.7 \
  /nix/store/ps4n20vv9ymdv8pvjv1zdbm83dgmb0jp-python3.13-tensorflow-datasets-4.9.10-dist \
  /nix/store/ff7yy7fdrs11zf02qr2lnq0v94gpafvw-aclpubcheck-0.1-unstable-2026-09-11-dist \
  /nix/store/68gglw5dkjihb0znjkvx5b6v48d26n4q-python3.13-meshtastic-2.7.11-dist \
  /nix/store/ikd1bgfd7yf2j4pswdvsh27y2kpgrfps-python3.14-pandera-0.33.1-dist \
  /nix/store/7nln271z4smhi2hq8mvpg5na1a24pars-python3.13-pandantic-1.0.1-dist \
  /nix/store/ralnjm8qirnmrgd018hiafpl846dx3lr-python3.13-pandas-stubs-3.0.5.260914 \
  /nix/store/bbyqnp0fkp5n1zzky9yczrnqsm6jv34y-python3.13-pyreadstat-1.3.7 \
  /nix/store/9mqmzmqa36sb7g1647dlcfaz1hv1qplm-python3.13-pandera-0.33.1-dist \
  /nix/store/zdr4abxxqvb47yvnz32fyzb1j0mn5yl2-python3.13-pdfplumber-0.11.10 \
  /nix/store/s4bljdbjh0aywrv61n1sm7z62ng01jab-python3.14-pandantic-1.0.1 \
  /nix/store/snlfjy61pmlxplnzp1z9nry0pdnhs2ps-python3.13-pandas-stubs-3.0.5.260914-dist \
  /nix/store/8qm83fbjb2svm52f31p56ql899yswpxi-python3.14-pandas-stubs-3.0.5.260914 \
  /nix/store/kf99i72ppk86xwxjchdw16bid0n0h6iv-python3.14-pandas-stubs-3.0.5.260914-dist \
  /nix/store/f1q3nkla0gz5l4cdlysq5nw08y5dcxq9-python3.13-clu-0.0.12-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hy6q5p7i51w6mw01h96hflnbhyxw7s6r-python3.14-pandera-0.33.1-dist \
  /nix/store/8yk3cfmdqhshfkf7f678nyb6g1fhbsva-python3.14-pandera-0.33.1 \
  /nix/store/n457ixh1ln95gn9bpaplfbi7ysal5d3q-tocpdf-0.3.9-dist \
  /nix/store/kda10k48xd5gny0s5rpi6mwn18dmkckb-python3.14-pandantic-1.0.1 \
  /nix/store/x47wyznjfdi2prjsqnhla2d4mzba37sq-python3.14-mlcroissant-1.1.0-dist \
  /nix/store/7cn579y92a7nk7x7p6z2f58cym4vh2c3-python3.13-pandera-0.33.1 \
  /nix/store/r2vl6i6p5k2x6sqi1z1vf1xwddhx503h-python3.14-pdfplumber-0.11.10 \
  /nix/store/v9ycg1shxmj2kynmgn43fr447zf967vf-markitdown-mcp-0.1.8-dist \
  /nix/store/9dkvq9yzrivjipn6n3g2rvz05gzjgg6q-python3.13-mlcroissant-1.1.0-dist \
  /nix/store/kpr7rxlb9wqhpf0c2nqki91pk9a5ypz0-python3.13-pyreadstat-1.3.7-dist \
  /nix/store/9qmvq4pz46cqdq6jdi3rnsjfwjlnjp28-python3.14-pyreadstat-1.3.7-dist \
  /nix/store/1hcw2c4gn4l9hbhrnl3qj8knxs9w9qw7-python3.14-pandas-stubs-3.0.5.260914 \
  /nix/store/nhz4cfvi7z72gbkix1c0rzzm8iysf3jd-python3.14-layoutparser-0.3.4-dist \
  /nix/store/5qp49ajv7cf53r9sw1diqypf4rvzp8rf-python3.14-meshtastic-2.7.11-dist \
  /nix/store/sf856vbxwzfqgx1wfcn2a2bmvf4jvd9i-contact-1.7.2-dist \
  /nix/store/3qvmibkgcbicdpd2wfjrmsgx0a8ps5aj-python3.13-pyreadstat-1.3.7 \
  /nix/store/ysi2qg5np6c0ik9g1352sphj2rpyy5af-python3.14-pdfplumber-0.11.10-dist \
  /nix/store/1gvbln3fpydv26h5nbv9g4s1zhb9irwv-python3.14-layoutparser-0.3.4 \
  /nix/store/p1nh4mr0vyyly9mbfpq6w3s7d2vy3kcc-python3.13-meshtastic-2.7.11-dist \
  /nix/store/zs7mi94hi05d0skb9baqi256jm9giv2z-python3.13-pandas-stubs-3.0.5.260914 \
  /nix/store/p0xmr63nkk2mlvr39vjhizkhwjv21lgs-python3.14-mlcroissant-1.1.0 \
  /nix/store/r74x3658bmgqal03mc9xk72xqzslvic6-python3.13-layoutparser-0.3.4-dist \
  /nix/store/5y66q1ar5afcznxbmvjglmyh66kj8amx-python3.14-pandas-stubs-3.0.5.260914-dist \
  /nix/store/4kf0k2z42wxl3d199n8dzy65i564ll91-python3.13-pdfplumber-0.11.10 \
  /nix/store/ms6iazfcr1zz1rfqwa1s00n87nwnqfmw-python3.14-pandera-0.33.1 \
  /nix/store/v8cdfmg1zvrlbphlkhpics330iinvnx4-convertx-0.20.0 \
  /nix/store/byb1hl2lfhi4sdmdsw4sybi9ngwyc5k4-python3.13-pandantic-1.0.1-dist \
  /nix/store/fa7ms6ggvn2s1dab6mkrvg5by9azx1ar-python3.13-pandera-0.33.1-dist \
  /nix/store/8zgap892pzik11akryjl8hx81cas6rcm-aclpubcheck-0.1-unstable-2026-09-11-dist \
  /nix/store/qsimc7hmlw1j4i59j6rjvgfcg9ahdhgi-markitdown-mcp-0.1.8 \
  /nix/store/p7r9l703cvncsr97cwf16cln6z3wilb1-python3.13-meshtastic-2.7.11 \
  /nix/store/wwacaw7h1fq95i5kq6j2s71qmx6l1mi8-python3.13-pdfplumber-0.11.10-dist \
  /nix/store/7yivj0klb666r42z6cqr2ivzvnlmwf7h-python3.13-mlcroissant-1.1.0 \
  /nix/store/rw1dcvd8lh0vm0y1y9vxqbilqlkkwd24-alpaca-9.2.5 \
  /nix/store/9n9m1akdpa0pdp0rmcijg8gy8gmjhc00-python3.13-pandas-stubs-3.0.5.260914-dist \
  /nix/store/hd07c6qch1z2lkhcfv1rmp40wm0vd373-python3.14-pandera-0.33.1-dist \
  /nix/store/4v7qaxgn8lr8798xs6h4fvyn9jschv2x-python3.14-pandantic-1.0.1-dist \
  /nix/store/glxns31dmpi54g4vacwgp6yx9lzra8cd-python3.14-meshtastic-2.7.11 \
  /nix/store/5xdvlbd1cahz2fn500z1k5acgwz4gfip-python3.14-meshtastic-2.7.11-dist \
  /nix/store/svkk5fwr12b8wfzsip3i8g7j7sjwd3xj-aclpubcheck-0.1-unstable-2026-09-11 \
  /nix/store/jja7jbfg9i4g700ww4q0qizanshr13v5-contact-1.7.2 \
  /nix/store/25gyr3b00kgiy549c3pc7irly55x1w2r-tocpdf-0.3.9 \
  /nix/store/8nwnwmk06cqmzs5075k421awv9cj8sz9-python3.14-pyreadstat-1.3.7 \
  /nix/store/i1msd6qbcq1ds6ysmq8i5g9rij1bvi8w-python3.14-meshtastic-2.7.11 \
  /nix/store/113vn791xy2sfq6a2qbwkhcfr1mg2h22-python3.13-pandantic-1.0.1 \
  /nix/store/8dgp2vsgrkcnbdp0zv9z9nzp6gp6xjv5-python3.13-layoutparser-0.3.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i8h8kyllql488a8v54l9hd4vyzkd08kn-python3.14-mlcroissant-1.1.0 \
  /nix/store/d40jg5wz2k8d62z7pxfgc9ydj2626fl8-python3.14-markitdown-0.1.8 \
  /nix/store/giv3621ypv4nb0b8nvbiz69ygc2gf2m6-python3.13-layoutparser-0.3.4-dist \
  /nix/store/21ivn3f7fnpxh0fnpj4qrziljcyibk0r-python3.13-pandantic-1.0.1 \
  /nix/store/0b5zrgy00jp3h3q6954k5jlqyxbh2bsy-python3.13-pandas-stubs-3.0.5.260914-dist \
  /nix/store/qs4rw7zlcqpvn13v0cf6b8n7q625jny3-python3.13-mlcroissant-1.1.0-dist \
  /nix/store/3f6ma4gvi32w6sp3w25gxzzjwglskc5w-markitdown-mcp-0.1.8 \
  /nix/store/k8prl2jgwrw1jaak51h1cqlzb06dgy2v-python3.14-layoutparser-0.3.4 \
  /nix/store/5gjzpjcdhrg5n5vmkpc42ly7aqf5qzn8-python3.14-mlcroissant-1.1.0-dist \
  /nix/store/zdbjbdslklk9nviwyw34k67x2nqnim8r-python3.14-markitdown-0.1.8 \
  /nix/store/anwmlr0d79wpw8disfmhdh7fav77f9hf-python3.14-pandas-stubs-3.0.5.260914-dist \
  /nix/store/nak3i5bjml2ya67vxrlmmy3f8k737307-python3.13-pyreadstat-1.3.7 \
  /nix/store/xcwmb46s9cgnq4s129qdm3vm08cg50ja-python3.14-layoutparser-0.3.4-dist \
  /nix/store/9397q6gn8skng2plk8qnkn9qaigl1p39-python3.14-pandera-0.33.1-dist \
  /nix/store/27svpcjlxhi234fj0y8brkyfp9zv8ww3-python3.14-pandantic-1.0.1 \
  /nix/store/ynny2ziwns4nvlddp5gwa4f7zsgni94b-python3.13-pandas-stubs-3.0.5.260914 \
  /nix/store/wp5vg6wh04a7kwkkhn3bssr8mv8aw9jn-python3.14-unstructured-inference-1.1.7 \
  /nix/store/8xzwb318blcf9lga79y1gyyrkw6mcx8g-python3.14-markitdown-0.1.8-dist \
  /nix/store/vhz56hql8pyrf2yi0fym961wqb01v3h2-python3.13-mlcroissant-1.1.0 \
  /nix/store/7mjfpcmsz3fm60zipq1ckxvv14xnhshs-python3.13-pdfplumber-0.11.10 \
  /nix/store/j9kpripkmkxdvn3k3ikzjf3dvj0azcv0-python3.13-pdfplumber-0.11.10-dist \
  /nix/store/vn8f11k1rq96ryvyy0rwq7ixqvrvxb86-python3.13-pyreadstat-1.3.7-dist \
  /nix/store/6jgsnaz7j40p6wg92553k6x93yw52xzg-python3.14-pandera-0.33.1-dist \
  /nix/store/kpfz3kk6yw57bh3mpxjgp952v1xszq7c-python3.13-unstructured-inference-1.1.7 \
  /nix/store/fcyn7capw5f4jxhd4agr03np63385cvc-python3.13-layoutparser-0.3.4 \
  /nix/store/g0zm65k9b499ll5jvsqvnlbxknfyahjb-python3.14-unstructured-inference-1.1.7-dist \
  /nix/store/05n01vwgqhylry72k8z0bxy9vymzxf6v-python3.13-pandera-0.33.1 \
  /nix/store/py0jskxdsqh71swgdwzm8lr7bcnfaxm0-python3.13-pandera-0.33.1-dist \
  /nix/store/cgpya39kqpxalx9w99shml9r25h49gsv-python3.14-pandas-stubs-3.0.5.260914 \
  /nix/store/yis0mak8s43q4y6h91gb0han649p50gn-python3.14-pandantic-1.0.1-dist \
  /nix/store/5y2c2g6sr3r3315jq4fdf9s9xixlpxp7-python3.13-pandantic-1.0.1-dist \
  /nix/store/zfgxjkfhbxjxpq9bvsrg2d5mgqd4qblz-python3.13-markitdown-0.1.8-dist \
  /nix/store/gn4l7d194ppsmwv4kdc5qn409rklmhcl-tocpdf-0.3.9 \
  /nix/store/4rn94xlcn3jlpv628kav429da3ldc30b-python3.14-pdfplumber-0.11.10-dist \
  /nix/store/63vvk7k8d979q0mf14sa00f2rlqlc8wn-python3.14-pyreadstat-1.3.7-dist \
  /nix/store/13hcszbxrb5bp1idw31b6hy37vzsdv3p-aclpubcheck-0.1-unstable-2026-09-11-dist \
  /nix/store/xmqm4iw4wcd0h0qsfgsw92fa0rg619sp-python3.14-pdfplumber-0.11.10 \
  /nix/store/d58nbpz7h8xg5zpj4a18d41pwjyvpmil-python3.14-pandera-0.33.1 \
  /nix/store/2x9i334dhqlcxf3divmsw524i8jpqg30-python3.14-pyreadstat-1.3.7 \
  /nix/store/vrchzgih75b478zib5kjpfa3gb5lj4jp-aclpubcheck-0.1-unstable-2026-09-11 \
  /nix/store/3x3j1zw04c2r94iwwkr3z75wvw242m56-python3.14-pandera-0.33.1 \
  /nix/store/brkhnqwcciql6cf2wrsbsxyfwmjnmn35-markitdown-mcp-0.1.8-dist \
  /nix/store/parblk24vh7dp7q8cj746p4dwh3c3nab-tocpdf-0.3.9-dist \
  /nix/store/wnmj0c3vffbb247pvk129pzv8rp1j245-python3.14-markitdown-0.1.8-dist \
  /nix/store/23pgsbbxmyabb77315vhyhhwly3sajj7-python3.13-unstructured-inference-1.1.7-dist \
  /nix/store/d0lr4zg85ma8ihr8fglpqv8f62cfi20j-python3.13-markitdown-0.1.8
```
---
### `x86_64-linux`

  :white_check_mark: 33 packages built:

- contact
- aclpubcheck
- markitdown
- markitdown-mcp
- meshtastic
- pandera
- alpaca
- convertx
- python313Packages.clu
- python313Packages.dm-sonnet
- python313Packages.markitdown
- python313Packages.mlcroissant
- python313Packages.pandantic
- python313Packages.pandas-stubs
- python313Packages.pandera
- python313Packages.pdfplumber
- python313Packages.pyreadstat
- python313Packages.tensorflow-datasets
- python313Packages.unstructured-inference
- python314Packages.layoutparser
- python314Packages.markitdown
- python314Packages.meshtastic
- python313Packages.meshtastic
- python314Packages.mlcroissant
- python314Packages.pandas-stubs
- python314Packages.pandera
- python314Packages.pdfplumber
- python314Packages.pyreadstat
- python314Packages.unstructured-inference
- tocpdf
- python314Packages.pandantic
- python313Packages.layoutparser
- unstructured-api

---
### `aarch64-linux`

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
- python313Packages.pandera
- python313Packages.mlcroissant
- python313Packages.pyreadstat
- python314Packages.layoutparser
- python314Packages.meshtastic
- python313Packages.pdfplumber
- python314Packages.pandantic
- python314Packages.pandas-stubs
- python314Packages.pandera
- python314Packages.mlcroissant
- python314Packages.pyreadstat
- python314Packages.pdfplumber
- tocpdf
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
- python313Packages.pyreadstat
- python313Packages.unstructured-inference
- python314Packages.layoutparser
- python314Packages.markitdown
- python314Packages.mlcroissant
- python314Packages.pandantic
- python314Packages.pandas-stubs
- python314Packages.pandera
- python314Packages.pdfplumber
- python314Packages.pyreadstat
- python314Packages.unstructured-inference
- tocpdf
