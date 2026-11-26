From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-mptt: 0.21.1 -> 0.25
Date: Thu, 26 Nov 2026 03:29:31 +0000
Message-ID: <593016.c7181765548@nixpkgs.nixlore.dev>
In-Reply-To: <593016@nixpkgs.nixlore.dev>
References: <593016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593016#issuecomment-7181765548
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126032931.3dviD4S8EB44PLpVEca2rC36qAw375dyAixm8C-j7fE@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593016`
Commit: [`fa32c056d9c9e2d148dff85a04158a26b6b8a166`](https://github.com/NixOS/nixpkgs/commit/fa32c056d9c9e2d148dff85a04158a26b6b8a166) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fa32c056d9c9e2d148dff85a04158a26b6b8a166..pull/593016/head))
Merge: [`8d0fcf7a5a919d9ce0661148a3c62163ec3c19e4`](https://github.com/NixOS/nixpkgs/commit/8d0fcf7a5a919d9ce0661148a3c62163ec3c19e4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45746194290/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gkp129kj1wwgjvz3d0gkv90wg543j2yw-python3.14-netbox-cable-labels-0.1.0-dist \
  /nix/store/2zdh5vmh9khhhy0ad8f3f7wy424nvkl8-python3.14-netbox-qrcode-1.0.0-dist \
  /nix/store/jwyd5572fk7868wfjr9dk9jhf7mjcp4n-python3.14-netbox-lifecycle-1.1.11-dist \
  /nix/store/cvqil8smbvs6prsmw761irqh5pr3bbyx-python3.14-django-mptt-0.22-dist \
  /nix/store/dyg3w6q998i9mr5fi5pp7ams2pxbxqxd-python3.14-netbox-routing-0.5.1 \
  /nix/store/29irnfxd72kpf8zap6206137xrlkb46g-python3.14-netbox-secrets-3.2.0 \
  /nix/store/i9zqms6gm42dxzpqbvx87383rgbf01nr-python3.14-netbox-facts-0.1.1-dist \
  /nix/store/ssgy73ljj5yvhyf1lwkqgwhxx5brdvg1-python3.14-netbox-documents-0.8.7-dist \
  /nix/store/cs5wk49bbg0009lr931i55h43jkm02va-python3.14-netbox-security-1.6.9-dist \
  /nix/store/f84ibwx6csm8rg9acz1jgzksqvp6pwg1-python3.14-netbox-peering-manager-0.4.0-dist \
  /nix/store/bd1yjg5cqrrk0gsiblbjccq1rk1i22rq-froide-govplan-0-unstable-2025-07-14-dist \
  /nix/store/fghvqg75jzxjw5k2k2p1i0zxqz3cjxyk-python3.14-netbox-plugin-prometheus-sd-2.2.0 \
  /nix/store/qjrd7nrgvvv0m7j28izljrwbar5faqvv-python3.14-netbox-secrets-3.2.0-dist \
  /nix/store/sk3cbcv8vyqkzc8zwj79cgkzbx6kf366-python3.14-netbox-sqids-0.3.0-dist \
  /nix/store/wzj481jj03x7hix22npi45gfaa80qz31-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/1sp9j17la6d019w3zq54s0ah5x4f6zgd-python3.14-netbox-fms-0.5.1-dist \
  /nix/store/bm7aalhxn2abaqq3pcb3wj6afiqbpvih-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/w1zm7i87xy9haql93yr7y6rm90mgd9d8-python3.14-netbox-cable-labels-0.1.0 \
  /nix/store/kfznc8vwa1gy43japbrg00bs759px1pc-python3.14-netbox-topology-views-5.0.3-dist \
  /nix/store/fh7lqgn2gn7ch2103vf2a0x8xgcn6sj4-python3.14-netbox-inventory-2.7.1-dist \
  /nix/store/882gap9f4mxh9i6gbc3lkxr88klrcfc8-python3.14-netbox-lists-4.0.4 \
  /nix/store/cp4g2kybqgqwddfq7vmrnjcazi4wlsrh-python3.14-netbox-contract-2.6.1-dist \
  /nix/store/2b2ghk194mfzy3pbrx0azj163g8hjp4k-python3.14-netbox-rir-manager-0.4.0-dist \
  /nix/store/4wsibfyc8vxr3kv1z0b6i38k8dahmcf8-python3.14-netbox-config-backup-2.2.3-dist \
  /nix/store/azn9kdi7abbyd32fybxdgi5dcl9fz4m5-python3.14-netbox-topology-views-5.0.3 \
  /nix/store/bpa540imi7fwd1ayr2xs0jxfn79p7z18-froide-govplan-0-unstable-2025-07-14 \
  /nix/store/b0rl3gq6xp5jrpdcjng60y4gv7y7kry4-python3.14-netbox-reorder-rack-1.1.5-dist \
  /nix/store/ssfr5zjq0wrz0qprn4ldv59anv95y850-python3.13-django-mptt-0.22-dist \
  /nix/store/yrylr089srwhb2fj6g1prirypi9chh0r-inventree-1.7.2-dist \
  /nix/store/jgzhs4gpzb51j8g49fj7d62szl6dx4vq-python3.14-netbox-facts-0.1.1 \
  /nix/store/srn81j0vgpk04rpdax2hm7sla0yqp8ag-python3.14-netbox-rir-manager-0.4.0 \
  /nix/store/sk5x8zy8lkna2nl2ni10k4sqcz7fcn2f-python3.14-netbox-security-1.6.9 \
  /nix/store/q9a4wcalrwz3fgl7n1j7p8vigb45jsrh-python3.14-netbox-wdm-0.3.0-dist \
  /nix/store/cw737bnrjgxqpqwjypvi934samnjfkck-python3.14-netbox-custom-objects-1.0.0-dist \
  /nix/store/16jjw0apdsgnfc9ii3hr9xv982md74y6-python3.14-netbox-wdm-0.3.0 \
  /nix/store/frh6j7lyfq01fcc2whzz9s2dry7vcnii-python3.14-netbox-bgp-0.20.2-dist \
  /nix/store/bjfg4rn39gi06fdkr88b91qj8vsvx53r-python3.14-netbox-floorplan-plugin-0.9.2-dist \
  /nix/store/gxb37qc2d6241z74xrwfsxsqf8znx5ln-python3.14-netbox-lifecycle-1.1.11 \
  /nix/store/jfm2ih0isr9m92sa4r79naahvxnxg5py-python3.14-netbox-contract-2.6.1 \
  /nix/store/zlnwwqa0x0sn1r3yh90g0sil2mhsnd5f-python3.14-netbox-bgp-0.20.2 \
  /nix/store/chjgyjk68sg306l24g67f82qqccgj850-python3.14-netbox-interface-synchronization-4.5.8 \
  /nix/store/v8ikzr60pgwlkgwynzgm46pvf8jdha57-python3.14-netbox-routing-0.5.1-dist \
  /nix/store/2ljw7qranlsxzgbiikgpq5bx03cp1vsg-python3.14-netbox-plugin-prometheus-sd-2.2.0-dist \
  /nix/store/lprlimg2z5ixvr8lf36n8ivpprf809cl-python3.14-netbox-interface-synchronization-4.5.8-dist \
  /nix/store/nhsyiw89pbkaz9hgxc173cqqx5g9wn9l-python3.14-netbox-custom-objects-1.0.0 \
  /nix/store/sdzyaxzwrn7ilwwmsjhfx9a3ggxj0cgh-python3.13-django-mptt-0.22 \
  /nix/store/1cj1ldk6kp73dgv3sxgcc4bq408syc71-python3.14-netbox-notices-1.4.0-dist \
  /nix/store/prbzxzng7j2ndjy5lf8rnkzjq0n5wz5s-python3.14-netbox-documents-0.8.7 \
  /nix/store/wpvi0xq5d49ydwnmr025zfbwc6g8rhsw-python3.14-netbox-fms-0.5.1 \
  /nix/store/bcmm5c2idb1ab79g5c3y5q2mpg2s3qxv-netbox-4.7.3 \
  /nix/store/1sadn18lnfaisyvljb4yw7446mllrd5p-python3.14-netbox-notices-1.4.0 \
  /nix/store/gr5k8far9vi472ikmk4hm8ifh5mdcpw5-python3.14-netbox-inventory-2.7.1 \
  /nix/store/62frxkqmqxsy22wr9ynhbb420cknxy8j-python3.14-netbox-floorplan-plugin-0.9.2 \
  /nix/store/h209psd3b70q4p9m47kcj2h1msvqjvrp-python3.14-netbox-config-backup-2.2.3 \
  /nix/store/kb8j92xxi5i6krghwh862avsm8jsq007-python3.14-netbox-sqids-0.3.0 \
  /nix/store/ra5dcw2njvwvn6pd3nyzrxb8a4k8jzrx-python3.14-netbox-data-flows-1.6.0 \
  /nix/store/mbvgcdznkwqfx46bfm6105gambh1lbw3-python3.14-netbox-attachments-12.0.0 \
  /nix/store/1y0diblb56yfr11isg2ari1hwpnvvg26-python3.14-netbox-lists-4.0.4-dist \
  /nix/store/y06hrki39dbnfj1kkkj534bn0ifgg793-python3.14-netbox-qrcode-1.0.0 \
  /nix/store/r53jz53cryjv1z84y50qmvaa5h63nma2-python3.14-netbox-peering-manager-0.4.0 \
  /nix/store/34s6wsc8sxg9ls3i0fi54hnf8i28imn3-python3.14-django-mptt-0.22 \
  /nix/store/n1vq2hf6yhg94cycv0mi818a2js6q25r-python3.14-netbox-reorder-rack-1.1.5 \
  /nix/store/k3cfr92mm84fzkmrnv1s5dbp22083dl5-python3.14-netbox-data-flows-1.6.0-dist \
  /nix/store/br5mki2prgn90068h5wzq66ysiz5brgv-inventree-1.7.2 \
  /nix/store/xpa6bw8nh10hsv7c4wscrfp264w22hng-python3.14-netbox-attachments-12.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f6vz2llkixy5h2s55v00s9h86ybsw3xq-python3.14-netbox-rir-manager-0.4.0 \
  /nix/store/l4h6p7qz0lccicppsz99syy223pv2lix-python3.14-netbox-interface-synchronization-4.5.8-dist \
  /nix/store/nfkhh9g84f8j1hvdv615frphy4fgidd1-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/6m0rh3xa2j3a1gfz64xcjifwfas1ksmx-python3.14-netbox-sqids-0.3.0 \
  /nix/store/ra3zzv56z0x5ymp42c1x2kr9hhda761p-python3.14-netbox-floorplan-plugin-0.9.2-dist \
  /nix/store/0i2pivj6hdwhx5nvh4idndx2kgz645p0-python3.13-django-mptt-0.22 \
  /nix/store/i1d1qd3vmwx3hr9cbyz9cbnlzzjpdvk0-python3.14-netbox-inventory-2.7.1-dist \
  /nix/store/swsnjzrxrwvzdsw7adhz4041r9qjnbi7-python3.14-netbox-qrcode-1.0.0-dist \
  /nix/store/xxdg5m0nka5wlkx85yknbqiswxv1slf8-python3.14-netbox-lifecycle-1.1.11 \
  /nix/store/3y82zl9jagyjwj5kpw1n4l8wp8hcr86n-python3.14-netbox-reorder-rack-1.1.5-dist \
  /nix/store/j1p5wxyxjcpikaz03qgwkr298cxmgjqj-python3.14-netbox-bgp-0.20.2 \
  /nix/store/fnyr63pf56kqiaqgribv9lgxnp2k4783-python3.14-netbox-security-1.6.9 \
  /nix/store/qasqgjblk5nalxcigx2n978hlazi851g-python3.14-netbox-lifecycle-1.1.11-dist \
  /nix/store/j1bcnilkxr49pyv5wjqnhqysplc14jna-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/fwzisdl8h62g4by0fij826kc4bvqj1qf-python3.14-netbox-config-backup-2.2.3 \
  /nix/store/5kqxwvmb25g5lz7zdq3kspffxpc4srq1-python3.13-django-mptt-0.22-dist \
  /nix/store/b687z9b3zy2qb60fqsk2by7di29s3pw9-python3.14-django-mptt-0.22 \
  /nix/store/w1gci2l92vyc2niljsblywk57rna98bm-python3.14-netbox-lists-4.0.4-dist \
  /nix/store/32mgzgwbb0fjb8wswbb0fhajkz3w5cz6-python3.14-netbox-attachments-12.0.0 \
  /nix/store/8dyba8z7s2bw8xbgb7hd05rikxn2gw8w-python3.14-netbox-config-backup-2.2.3-dist \
  /nix/store/d21cjbm8qd5qpg49hn5976lbyy3j7six-python3.14-netbox-wdm-0.3.0-dist \
  /nix/store/rkdxxclg74wd63ianqkz2fgrvgk7m6b2-python3.14-netbox-routing-0.5.1-dist \
  /nix/store/zmhlijlw8m1h75vfv0mxhxcpc9bzxy3w-python3.14-netbox-contract-2.6.1-dist \
  /nix/store/a8cjk8frgzyk92c2yx4nzsjv3dlch47p-python3.14-netbox-facts-0.1.1 \
  /nix/store/16fh7gfy1fi4sslr2zrvfvh3l3gqpicm-python3.14-netbox-data-flows-1.6.0 \
  /nix/store/vxcajd48dpccjyfbv6dix1ppyy2lv0i5-python3.14-netbox-plugin-prometheus-sd-2.2.0-dist \
  /nix/store/93d78pcg8ssmlsxcnsjk17nzx9hw5s9l-python3.14-netbox-bgp-0.20.2-dist \
  /nix/store/60jm2q8aabhqxni8rpnb6ibqnv4kxf79-python3.14-netbox-inventory-2.7.1 \
  /nix/store/rfl0sdq36kglqx7xxia1cl67mxw9kjmv-python3.14-netbox-sqids-0.3.0-dist \
  /nix/store/cy0vjy6bym102c5fyr5sbmjn1rbg56b3-python3.14-netbox-peering-manager-0.4.0-dist \
  /nix/store/y05w2pqljnzssb8yq53kr11am193sjfa-python3.14-netbox-data-flows-1.6.0-dist \
  /nix/store/vq5fr6j6zp8m2xwis0y7vjll5rvqnrdk-python3.14-netbox-rir-manager-0.4.0-dist \
  /nix/store/i3hwcyqgwackngc3g0k54cymd7495vww-python3.14-netbox-documents-0.8.7-dist \
  /nix/store/cr9h83bwasw4hgcb02ws2wy1b8wfp1aq-python3.14-netbox-qrcode-1.0.0 \
  /nix/store/pd5dn29wwd95xpfhd7fi16aczramrjq0-froide-govplan-0-unstable-2025-07-14 \
  /nix/store/vkv7y96kc4d4409lhcyaiz4ai0yj7r0p-python3.14-netbox-wdm-0.3.0 \
  /nix/store/physgxzkflqdld7jg3ixcwk3dgz7mxwk-inventree-1.7.2-dist \
  /nix/store/0h0bpr6lv1sq6gh86pgvjx464wgmrlly-python3.14-netbox-routing-0.5.1 \
  /nix/store/3da9dflb30rnaybzc7xknmycl74mqnx5-python3.14-netbox-attachments-12.0.0-dist \
  /nix/store/apjl2f0npajvkh31pix4smpz2b81f97i-inventree-1.7.2 \
  /nix/store/ib86iba62263gcsyh930ndalnlk0v5zs-python3.14-netbox-cable-labels-0.1.0-dist \
  /nix/store/25ghlccjyq411mkf42mjnn45ca20kf78-netbox-4.7.3 \
  /nix/store/728qd55kijlclyq21yl1b3kpv9w6i638-python3.14-netbox-plugin-prometheus-sd-2.2.0 \
  /nix/store/mx1z8yb87600admvrrdy1kbfisfmrnx1-python3.14-netbox-interface-synchronization-4.5.8 \
  /nix/store/yx9fkrlpn1vcjgika1rkfbww1dj330xj-python3.14-netbox-fms-0.5.1-dist \
  /nix/store/aynkrm8n99mvx80nzwa310y0hchgnxmr-python3.14-netbox-peering-manager-0.4.0 \
  /nix/store/rzia2jgxrf20sdrbzn04dnwm0lcb5kxs-python3.14-netbox-facts-0.1.1-dist \
  /nix/store/1z54vw39xys63xym0zphz6dy3d66fcpa-python3.14-netbox-notices-1.4.0-dist \
  /nix/store/lqbrzvxw93pkaw5khy6bj0m717mzlkdd-python3.14-netbox-floorplan-plugin-0.9.2 \
  /nix/store/fpcb9nb5yy0b36f2n4d6l5721p3bq7ic-python3.14-netbox-lists-4.0.4 \
  /nix/store/yplscv8216w8n0hnncaw3gza5jrkd9iv-python3.14-netbox-custom-objects-1.0.0-dist \
  /nix/store/c1v62331n43czp2xrysgpb1yr3qcn631-python3.14-netbox-cable-labels-0.1.0 \
  /nix/store/d9iqszqcbbdrrgw6881p11x22rjwizjp-python3.14-netbox-secrets-3.2.0 \
  /nix/store/26mqfgyfvxjw80klm0kk20k65lpxmdxa-python3.14-netbox-reorder-rack-1.1.5 \
  /nix/store/7nlbd3f2vkd4zkflbrc351bi7bhcsbxj-python3.14-netbox-documents-0.8.7 \
  /nix/store/6w2ra6rzc5nj8vasc2fpyw6k5brfh8qb-python3.14-netbox-contract-2.6.1 \
  /nix/store/0fi61nbm9zwbycmcgnvny4kxn3262y9i-python3.14-netbox-fms-0.5.1 \
  /nix/store/fzcw9iccjj8mqhl83i0qmmwbqvv3n0n0-python3.14-netbox-topology-views-5.0.3-dist \
  /nix/store/75728izpqkxlm8h20haa507hz7kh3342-python3.14-netbox-security-1.6.9-dist \
  /nix/store/6vkq1zbrhdydxmvv2jcz9sx76i884d1z-python3.14-netbox-notices-1.4.0 \
  /nix/store/xxjc4s95bb29gd8j658r6p6d82csq4yz-python3.14-netbox-topology-views-5.0.3 \
  /nix/store/13gfxqhwqf2sqm93c819bzdk1ipvy7ij-python3.14-netbox-custom-objects-1.0.0 \
  /nix/store/s15yvhplb0dz62dszzw8g7rybakq13v5-python3.14-netbox-secrets-3.2.0-dist \
  /nix/store/8lv10x74n2z6didyb3ac7nhlssi5q2w1-python3.14-django-mptt-0.22-dist \
  /nix/store/gsmpay1vwbfscd6a9rpcwpjarn88qqig-froide-govplan-0-unstable-2025-07-14-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9ps4mhf7kllcri2ph49q1xnx4isb8qhn-python3.14-django-mptt-0.22-dist \
  /nix/store/hchl2jkkq7g0hlqz2cvbxi7c1g2qrail-froide-govplan-0-unstable-2025-07-14 \
  /nix/store/72dvqpbn2dwaasyifkbvga3ipbwg8594-python3.13-django-mptt-0.22 \
  /nix/store/x8nmpiymix9aapjvys0f95mxlnibs30p-python3.14-django-mptt-0.22 \
  /nix/store/6kn01cimiy9gc2v47k6lyh8769yk1a0p-python3.13-django-mptt-0.22-dist \
  /nix/store/8jq1ihdl4qqh3waqik58zgl5ynqaax14-froide-govplan-0-unstable-2025-07-14-dist
```
---
### `x86_64-linux`

  :white_check_mark: 33 packages built:

- netbox (netbox_4_7)
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-cable-labels
- inventree
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-facts
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-notices
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-rir-manager
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-sqids
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-wdm
- froide-govplan
- python314Packages.django-mptt
- netboxPlugins.netbox-contract
- python313Packages.django-mptt

---
### `aarch64-linux`

  :white_check_mark: 33 packages built:

- netbox (netbox_4_7)
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-cable-labels
- inventree
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-facts
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-notices
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-rir-manager
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-sqids
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-wdm
- netboxPlugins.netbox-contract
- python314Packages.django-mptt
- froide-govplan
- python313Packages.django-mptt

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- froide-govplan
- python313Packages.django-mptt
- python314Packages.django-mptt
