From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyreadstat: 1.3.5 -> 1.3.9
Date: Fri, 23 Oct 2026 12:22:50 +0000
Message-ID: <553462.c6364772716@nixpkgs.nixlore.dev>
In-Reply-To: <553462@nixpkgs.nixlore.dev>
References: <553462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553462#issuecomment-6364772716
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023122250.swbAwHGyfQ0ud8YtWfwCt9WH5O2dtM9yrXqRhnOWW5s@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 553462`
Commit: [`31213fdae7c27fdf8fdb6f7aaaf03e4aafd090f3`](https://github.com/NixOS/nixpkgs/commit/31213fdae7c27fdf8fdb6f7aaaf03e4aafd090f3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/31213fdae7c27fdf8fdb6f7aaaf03e4aafd090f3..pull/553462/head))
Merge: [`029836d420b2a56adb960d9fc9ff6e97f2a671e9`](https://github.com/NixOS/nixpkgs/commit/029836d420b2a56adb960d9fc9ff6e97f2a671e9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39939558353/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pwdxglklv7hclqkg4xb0r1fx52gqkmgv-markitdown-mcp-0.1.8-dist \
  /nix/store/ldiypal87jn08cf90qjjbz3ifwmq9dy4-python3.13-layoutparser-0.3.4-dist \
  /nix/store/46nx2p20dakwg1mqm60r01waangqy676-python3.14-markitdown-0.1.8-dist \
  /nix/store/yc3iy2pz6524p016pal3c7va4737drqf-python3.14-pandas-stubs-3.0.5.260914-dist \
  /nix/store/fxlma0v4xvcajpgf9s2c0c9fxpqibaqz-python3.14-markitdown-0.1.8 \
  /nix/store/yvpz3209k8l063drj4fl91xyxbdnfhxj-python3.13-unstructured-inference-1.1.7 \
  /nix/store/8dh2268h1472xh0zpn7p7jp90ayypgaf-python3.13-pandas-stubs-3.0.5.260914-dist \
  /nix/store/qhx9ynax6w39ilcs6n81gxihkni7c0xn-python3.13-pandas-stubs-3.0.5.260914 \
  /nix/store/fvbnwhm6c3wr5gca032zpx8jdrqlj12m-python3.13-pandantic-1.0.1 \
  /nix/store/96n4wcwkgwd53hn53d5xj8x3ycsxh9cr-python3.13-meshtastic-2.7.11-dist \
  /nix/store/q95clxw7hwr29blzph3sa0dcdvf1521s-contact-1.7.1 \
  /nix/store/80g7fspf4nq2q07j26vz2af18k05y795-python3.13-unstructured-inference-1.1.7-dist \
  /nix/store/2v44a8hdjyrpxhqdrr6li728bk2mazgh-alpaca-9.2.5 \
  /nix/store/m041xg15b0hx1ipzzig6iv4ykqz11ba8-python3.13-markitdown-0.1.8-dist \
  /nix/store/1pmx5i56j8rrm0z5d41ai29383mjz7h7-python3.14-unstructured-inference-1.1.7-dist \
  /nix/store/wh4zrz1fmixkv64rkfdv9r60wqdm8isi-python3.14-pyreadstat-1.3.6 \
  /nix/store/21d41bs4hv8pw8b8cazn2nshnjxh5lb7-python3.13-clu-0.0.12 \
  /nix/store/n33l53xqfsiwivh3wmx0swbxvdb9kg51-python3.13-pandera-0.33.1-dist \
  /nix/store/gfdmx5mp5xjpsi6r1ldygv5czzfks0h0-python3.13-pandantic-1.0.1-dist \
  /nix/store/y8v12946rvq6pwspw4bggxg9szclsia0-markitdown-mcp-0.1.8 \
  /nix/store/wylv414iidkf5wkwzz24114shnfwxfav-python3.14-pandas-stubs-3.0.5.260914 \
  /nix/store/wizqyi83mpd7rcz8licpharypbx7awkx-python3.13-dm-sonnet-2.0.2 \
  /nix/store/s6aw3c8pqyksnflkik4l4idyz7cri95z-python3.14-pandera-0.33.1-dist \
  /nix/store/asxw9y16m0qdbbwy7h1zani2cgs8b6hp-python3.13-layoutparser-0.3.4 \
  /nix/store/d3van6bkfsdjcz2mx8zryn14ha05h4n6-python3.13-pdfplumber-0.11.10 \
  /nix/store/jyxqh7mwa5zm0c8kw5j5xgbvrk4166s1-python3.14-meshtastic-2.7.11 \
  /nix/store/f9h4jy688jg6hr9dsyrfc03zzcj6n465-python3.14-pandera-0.33.1 \
  /nix/store/6zb6ah35ags98daz4fyiiv7bz7y8pmbm-python3.13-clu-0.0.12-dist \
  /nix/store/w8fmnh7g4llyn5c8da10c4b38kz7h857-python3.14-pdfplumber-0.11.10 \
  /nix/store/hhd91cwb2f3bzv3ai034qysmc1f84wbk-python3.14-layoutparser-0.3.4 \
  /nix/store/mgbs34azajd2hm7my9qm4kdc9bgki6km-python3.13-tensorflow-datasets-4.9.10-dist \
  /nix/store/89mlwysx7cl7hqh2127qqp3p0ix0n9vk-convertx-0.19.0 \
  /nix/store/qnq01asl9308sbpznkrd6535d0gja774-python3.14-pyreadstat-1.3.6-dist \
  /nix/store/567nb1nqypv1j233ndbglacn885r37av-python3.14-layoutparser-0.3.4-dist \
  /nix/store/lk8ss2jj07kdh34y8n8r6rzaclgfzznl-python3.14-markitdown-0.1.8-dist \
  /nix/store/q3zzjcldssbyacrqc4gxcrf6yvsvl4kd-python3.13-pandera-0.33.1 \
  /nix/store/jlhs1pcgsv3pvlsx822cpjhasirakcrg-python3.13-pdfplumber-0.11.10-dist \
  /nix/store/z25bg37707isr3jy3wldi045fz0xdrzs-python3.14-meshtastic-2.7.11-dist \
  /nix/store/j3x30ihpz27i1bmlkylb702zpj4gkh0l-python3.13-pyreadstat-1.3.6-dist \
  /nix/store/9c3bm2bxwzsr589rn8rcqlwn42dd9rwc-python3.14-pdfplumber-0.11.10-dist \
  /nix/store/w5dp09qphzbdzqb5ppzrflhws2xbi7kb-python3.14-meshtastic-2.7.11 \
  /nix/store/i4dx3k9s2w4v7ihqaxq89i7ph2dnpdf8-python3.13-dm-sonnet-2.0.2-dist \
  /nix/store/b2pc5s8n0rqwvp3a5fzg7qq81pxacqmj-python3.13-pyreadstat-1.3.6 \
  /nix/store/ryyz68ycgpvrkblwq06xy5xlbnz87122-python3.14-unstructured-inference-1.1.7 \
  /nix/store/7ig6zya5dy014qkbrm163wr21as7kjhr-python3.14-pandantic-1.0.1 \
  /nix/store/nwpwvl3s64clf5hhjszbkjik9mzza7cf-contact-1.7.1-dist \
  /nix/store/vby6nsx749jc11jb3dnh1ix1xbc62c1d-python3.14-meshtastic-2.7.11-dist \
  /nix/store/pscfy04kkq5cqafmxm1cz2ihbya626ix-python3.13-meshtastic-2.7.11 \
  /nix/store/rb25y3qx70av6a79ry0r4391y9a2jhxw-python3.13-mlcroissant-1.1.0 \
  /nix/store/acnfpr4cmmsay5hb5ixxw30spn18zbmq-python3.13-markitdown-0.1.8 \
  /nix/store/jlacib6xif3v16436w8ywr2ncg4z545g-python3.13-mlcroissant-1.1.0-dist \
  /nix/store/snxb7xhh49vmxq7wv1b6ad8pfbg37117-python3.13-tensorflow-datasets-4.9.10 \
  /nix/store/9k7y4awwdv6x2pxjqkrj2jxki9zs25j2-unstructured-api-0.1.2 \
  /nix/store/vy7v90lcvzi6316wih9cg0nc0fp6qgpd-python3.14-pandantic-1.0.1-dist \
  /nix/store/xmgzfw9lhgb2bpwsmx8brp29liklsyld-python3.14-markitdown-0.1.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5gbcikgh8s1vi3vkv24cis7hd1vm4if1-python3.13-pyreadstat-1.3.6-dist \
  /nix/store/lqckcd7bybak0f0l6wzq1q1s02b367ng-python3.14-markitdown-0.1.8-dist \
  /nix/store/ww1dhk5ybbvcgk80wy9bwc8pm7372xpg-python3.13-layoutparser-0.3.4 \
  /nix/store/6lhi6fhf71n4m3l7qbkiyzrh8wgsnaqf-python3.13-meshtastic-2.7.11 \
  /nix/store/923j2vndrykr8jsckxqv63rj7f0nf2zv-python3.13-pyreadstat-1.3.6 \
  /nix/store/1h8wl9rk6nmxly31j1a9vwpagn2jqrbp-python3.13-pandantic-1.0.1 \
  /nix/store/idj5m5lkjs79xis373p2kfvng3722442-python3.13-pdfplumber-0.11.10 \
  /nix/store/gq47y434s5ii9i44g423fcdhxgswjqwi-python3.14-pandera-0.33.1-dist \
  /nix/store/2k321r5xji90vrv8fpdyfhx4wn2rk6fs-python3.14-markitdown-0.1.8 \
  /nix/store/anzc9g0s72q0hxq4hk6dfa17acasi3aq-alpaca-9.2.5 \
  /nix/store/jmiz9ab647izzxs470z6d382vdyl28pj-python3.13-pandera-0.33.1 \
  /nix/store/qqab95sr1z6if5v88s3rqsfbh448lzga-python3.14-pdfplumber-0.11.10-dist \
  /nix/store/21rhi21f7x5289cs31pfbmsjz4gqr45g-python3.14-pandera-0.33.1 \
  /nix/store/mc2z453sjq6wacsgdm5sdy4yqmlp6d9j-python3.13-pandas-stubs-3.0.5.260914 \
  /nix/store/lza8yjpjdnf83i18fa2s8nr3q29vnsqz-python3.14-meshtastic-2.7.11 \
  /nix/store/5kh8fkh0v0g57ka4q0ar4zk3ipknhvn7-python3.14-pandas-stubs-3.0.5.260914-dist \
  /nix/store/bs024kziyfs13s2w5j0yp38ibd2hprn5-python3.14-pandantic-1.0.1 \
  /nix/store/ms2kmgdngpgdyf5cyyv5kzazh2yisb8i-python3.13-pandantic-1.0.1-dist \
  /nix/store/z5nxyv6kckrnkhwh0445lki6l90aiaq2-python3.13-pandera-0.33.1-dist \
  /nix/store/gp8gzyrf9py8ypz9a7zx20kc5yhi15rs-markitdown-mcp-0.1.8 \
  /nix/store/w1bzc36kcinfw0xf7nd9pp3h4vfr3clp-python3.14-layoutparser-0.3.4-dist \
  /nix/store/184vq37vz7484lkfqikanmaxm8sy5b4v-python3.14-meshtastic-2.7.11-dist \
  /nix/store/cl71qw887l3knidc6i7vlia9i1kg7jby-python3.13-layoutparser-0.3.4-dist \
  /nix/store/yf26mg33j9gmrc93fsxm3nz388k4hw8k-python3.14-markitdown-0.1.8 \
  /nix/store/wafwzfahr8cwzacxk9f58majdrb94afp-python3.13-mlcroissant-1.1.0 \
  /nix/store/kg5zpi2mnaqxvzyg89s7dqac7pjicagw-markitdown-mcp-0.1.8-dist \
  /nix/store/avkv1pys89af91knrgbj4mb3nxbfph6w-python3.14-pandas-stubs-3.0.5.260914 \
  /nix/store/b1ybv54c0sk1jqx34sxqxbp0v45nhndv-python3.14-layoutparser-0.3.4 \
  /nix/store/4lpgv6m92x8lh4bfs76s5k5g1i9xrzm5-contact-1.7.1 \
  /nix/store/85j2naiwi0z1s8qir35q64qwjaadqb4l-contact-1.7.1-dist \
  /nix/store/kpqxgc01z4glhxa9fzaxcx6vak93gsia-python3.14-pyreadstat-1.3.6-dist \
  /nix/store/l08hw6qgry0x5aipndwvw299aaj33zbc-python3.13-markitdown-0.1.8-dist \
  /nix/store/4zg5fgj6rb757z99fy1i30i2q079pxlv-python3.14-pyreadstat-1.3.6 \
  /nix/store/6al02r0wld2j4iacc5h28cj013ksgyak-python3.13-meshtastic-2.7.11-dist \
  /nix/store/r7v23xnnmg895rgb7xl8cblaf6galah9-python3.13-pandas-stubs-3.0.5.260914-dist \
  /nix/store/34by8jh8lq77njhq3miqgq9wd0sbkkq6-python3.14-meshtastic-2.7.11 \
  /nix/store/vvwzxhax6xk178bnsps635bkkabi9gsp-convertx-0.19.0 \
  /nix/store/8brnvgmrr6h7k2n5cpm8wr26srgkd2j9-python3.14-pdfplumber-0.11.10 \
  /nix/store/4l23v0n5nrdv9zl1ga38zi4dzrs12yls-python3.14-pandantic-1.0.1-dist \
  /nix/store/cghwpjdd0j00n59kzk7bg4s8acmwa2g8-python3.13-markitdown-0.1.8 \
  /nix/store/zpmxp8cxx46b39gxkb25jiab6spvx84q-python3.13-pdfplumber-0.11.10-dist \
  /nix/store/a2jcj294ndj2p3icp1wxx2r0j5gls7sv-python3.14-meshtastic-2.7.11-dist \
  /nix/store/spqp3v0vbbb66j4gr7a5llbdhhvjxfll-python3.14-markitdown-0.1.8-dist \
  /nix/store/r7hws4bn603901rny5l35ibpqnp59fs6-python3.13-mlcroissant-1.1.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r6h81ghvb7ck70zswsy52i5dgrmzsix8-python3.14-markitdown-0.1.8 \
  /nix/store/mxcqbxpf44z0vl9876myqgap40qfb79f-python3.13-layoutparser-0.3.4-dist \
  /nix/store/zali6lgp9amlis4d0vz3xfyqngsw1c5y-python3.13-pandantic-1.0.1 \
  /nix/store/xbfklrgfi5hn5hqyqywmwifd2x5ss64q-python3.13-pandas-stubs-3.0.5.260914-dist \
  /nix/store/a7bsq5m8xzc73qp97m0hbp4808pbiy3l-python3.13-mlcroissant-1.1.0-dist \
  /nix/store/9wb3b8r8qwdpsy3136880pawhd5n6r62-markitdown-mcp-0.1.8 \
  /nix/store/ai3rlczx5qaba0v807d7l9wf04qriw51-python3.14-layoutparser-0.3.4 \
  /nix/store/0xkgi4g4f2ysygrfl6k1nlafh1ikyry4-python3.14-markitdown-0.1.8 \
  /nix/store/168xygzmzkcdn3c3bjw9bbf5k0jqv0al-python3.14-pandas-stubs-3.0.5.260914-dist \
  /nix/store/j51aq823hwnx8b46dzz4qny43xdvm1sx-python3.13-pyreadstat-1.3.6 \
  /nix/store/4np2r4lh9vn42r74sgwwiyr1kw4hsg3j-python3.14-layoutparser-0.3.4-dist \
  /nix/store/465dmp0acmj4mxpcx7qd64d3fqsfgqz5-python3.14-pandera-0.33.1-dist \
  /nix/store/4wkjwdrj1m0pb9vg5kklfy4s2xhkmcwk-python3.14-pandantic-1.0.1 \
  /nix/store/aw7vpf7j4k9bn9aq0p6gpbpa92jym1dy-python3.13-pandas-stubs-3.0.5.260914 \
  /nix/store/j51jywqarn1ihbm448ghlwqhnqgfrdfw-python3.14-unstructured-inference-1.1.7 \
  /nix/store/gzsryzj30ag7vmjjdyy596c38fvy6fvp-python3.14-markitdown-0.1.8-dist \
  /nix/store/vay9p82zqxzkcvpldjq9hgki7zy3w4xn-python3.13-mlcroissant-1.1.0 \
  /nix/store/xmfk6vz9qa6wy05iz8464fbksj0bl55y-python3.13-pdfplumber-0.11.10 \
  /nix/store/7n1fjsqdpwxacwlahpbpykqca8z1vp5d-python3.13-pdfplumber-0.11.10-dist \
  /nix/store/yx2jcw4lfq717frvhfhspxfnx2f09z7j-python3.13-pyreadstat-1.3.6-dist \
  /nix/store/v6k47vrmwbqd14acmm1axna60dnblfr1-python3.13-unstructured-inference-1.1.7 \
  /nix/store/wfprdv3iq34vn1381wxxicrw755w6wfd-python3.13-layoutparser-0.3.4 \
  /nix/store/1bvr8cfz9nrgrq5slh93vlcd9alm989p-python3.14-unstructured-inference-1.1.7-dist \
  /nix/store/msaqrdnr4zxlwjy4ryyyrwqx636g9aag-python3.13-pandera-0.33.1 \
  /nix/store/2s2crnrsrc8g3rqgj38p3vb2rkkzrqlv-python3.13-pandera-0.33.1-dist \
  /nix/store/fhhpxi0n55pxql1l3jynlv701bbcyrh0-python3.14-pandas-stubs-3.0.5.260914 \
  /nix/store/7dmf1xlfa2av8f611gd62mp92qrb7s7j-python3.14-pandantic-1.0.1-dist \
  /nix/store/f4frsqrfas26qfdcaa9qvjyj9149625b-python3.13-pandantic-1.0.1-dist \
  /nix/store/s3181yd08cdk3llnqmas291a7hxi5510-python3.13-markitdown-0.1.8-dist \
  /nix/store/38q4q468a3sa303qlpqayjfq2j03rfxb-python3.14-pdfplumber-0.11.10-dist \
  /nix/store/jflh4v6221sli9l1jwszxqnqyvgmwkpf-python3.14-pyreadstat-1.3.6-dist \
  /nix/store/4qwzfz1hbwlr2rhlib23hflhi40sd821-python3.14-pdfplumber-0.11.10 \
  /nix/store/lfv9ys7r9mnndkyhph23a0ixy8d449z7-python3.14-pyreadstat-1.3.6 \
  /nix/store/wf0cpdb2qz7hqs78m9vmdwjidgi57nld-unstructured-api-0.1.2 \
  /nix/store/a877bnrw1q83iwcpnpsh5lhc39pnji7n-python3.14-pandera-0.33.1 \
  /nix/store/x4q2fmhg7m2hqc56kw13y41cwyb7ybdd-markitdown-mcp-0.1.8-dist \
  /nix/store/iclhpb9vvh86d3kmyrkdwy42fxkk3ccx-python3.14-markitdown-0.1.8-dist \
  /nix/store/qr9b8b7m7bq3qz9sizlcqkah9wv010vg-python3.13-unstructured-inference-1.1.7-dist \
  /nix/store/w4ris5bjmq5122z22893yzkri0i999h0-python3.13-markitdown-0.1.8
```
---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- adscan
- crewai
- python313Packages.crewai
- python314Packages.crewai

  :x: 1 package failed to build:

- tocpdf

  :white_check_mark: 29 packages built:

- contact
- markitdown
- markitdown-mcp
- meshtastic
- alpaca
- python313Packages.dm-sonnet
- python313Packages.layoutparser
- python313Packages.markitdown
- python313Packages.meshtastic
- python313Packages.mlcroissant
- python313Packages.pandantic
- python313Packages.pandas-stubs
- python313Packages.pandera
- python313Packages.pdfplumber
- python313Packages.pyreadstat
- python313Packages.tensorflow-datasets
- python313Packages.unstructured-inference
- python313Packages.clu
- python314Packages.layoutparser
- python314Packages.markitdown
- python314Packages.meshtastic
- python314Packages.pandantic
- python314Packages.pandas-stubs
- python314Packages.pandera
- python314Packages.pyreadstat
- python314Packages.unstructured-inference
- python314Packages.pdfplumber
- convertx
- unstructured-api

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- adscan
- crewai
- python313Packages.crewai
- python314Packages.crewai

  :x: 1 package failed to build:

- tocpdf

  :white_check_mark: 23 packages built:

- contact
- markitdown
- markitdown-mcp
- meshtastic
- alpaca
- python313Packages.markitdown
- python313Packages.layoutparser
- convertx
- python313Packages.meshtastic
- python313Packages.pandas-stubs
- python313Packages.pandera
- python313Packages.pdfplumber
- python313Packages.pyreadstat
- python313Packages.mlcroissant
- python314Packages.layoutparser
- python314Packages.meshtastic
- python314Packages.pandantic
- python314Packages.pandas-stubs
- python314Packages.markitdown
- python314Packages.pandera
- python314Packages.pyreadstat
- python314Packages.pdfplumber
- python313Packages.pandantic

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- tocpdf

  :white_check_mark: 20 packages built:

- markitdown
- markitdown-mcp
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
- python314Packages.pandantic
- python314Packages.pandas-stubs
- python314Packages.pandera
- python314Packages.pdfplumber
- python314Packages.pyreadstat
- python314Packages.unstructured-inference
- unstructured-api
