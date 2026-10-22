From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pykka: 4.4.2 -> 4.6.0
Date: Thu, 22 Oct 2026 05:52:51 +0000
Message-ID: <572750.c6333813377@nixpkgs.nixlore.dev>
In-Reply-To: <572750@nixpkgs.nixlore.dev>
References: <572750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572750#issuecomment-6333813377
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022055251.naxvlr4FQUj7N5ECk_GZAmHMYrxCjS0zR8JA-yBLlxM@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572750`
Commit: [`1ae87fb4a2708d1a4615e6483b0f7fdbed800d56`](https://github.com/NixOS/nixpkgs/commit/1ae87fb4a2708d1a4615e6483b0f7fdbed800d56) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1ae87fb4a2708d1a4615e6483b0f7fdbed800d56..pull/572750/head))
Merge: [`40c833d99e13ade56cd09b65c41fea5aa82e0606`](https://github.com/NixOS/nixpkgs/commit/40c833d99e13ade56cd09b65c41fea5aa82e0606)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39451518610/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ri6lzmafgwphaira10406hn5kmcp70jq-mopidy-tunein-1.1.0-dist \
  /nix/store/7izg5bcav03nw0nsakidqmhcfhj1nbwr-Mopidy-Tidal-0.3.12 \
  /nix/store/pm49i5xiv5cd3f4gmrq2b7zclj6ya71y-mopidy-podcast-3.0.1 \
  /nix/store/2f7qrnqnf5wpg79zjl3abzjjwbx3x601-mopidy-muse-0.0.33-dist \
  /nix/store/4qzjxjf28536ivx42vy9xn7xd3bijx7i-mopidy-mopify-1.7.3-dist \
  /nix/store/54dzsjlk7bd5wzdbqwfr0xfp1lf9c0jp-mopidy-ytmusic-0.3.9-dist \
  /nix/store/90v5ygm555v51hlwy6ik0ln051zdwy3d-mopidy-notify-0.2.2-dist \
  /nix/store/dzvibdvz5bpjicc1fw6cm18rrxrs93sk-mopidy-mpd-3.3.0 \
  /nix/store/30mvvmlac03cz5lf8r65h3nbc4bxpn2d-mopidy-ytmusic-0.3.9 \
  /nix/store/wldx617m6vhggywasg1lshnksrbfir9h-mopidy-mpd-3.3.0-dist \
  /nix/store/j14xbm9kn99prgbjvkqrivg6gxavsf4b-mopidy-bandcamp-1.1.5-dist \
  /nix/store/m6xb10ni7752a7ff4dz738vd45yg272d-mopidy-listenbrainz-0.3.0-dist \
  /nix/store/50zvp6v51dwxh542xp9nh250d49fp4ks-mopidy-mopify-1.7.3 \
  /nix/store/spmljhmhic8fi592gzrsqbw93jmgqxyx-mopidy-podcast-3.0.1-dist \
  /nix/store/4qjqblvsgg7axii9xrfwk8gwxpflsmhf-mopidy-local-3.3.0-dist \
  /nix/store/2ni9gzq6a36sb290s5l83p38fq5czb1p-mopidy-youtube-3.7 \
  /nix/store/cml5zqph141ylq4pq4mhvc967gi624ln-python3.13-pykka-4.5.0 \
  /nix/store/s093yv53flvlbg8k33ir0h2hy38d6g2x-mopidy-subidy-1.0.0-dist \
  /nix/store/fzczxn84g8k7inaa3nvsqpx5zz3islv8-mopidy-somafm-2.0.2 \
  /nix/store/rbwx1n0pkxgqbfbrkqpvf5067ynvz29g-mopidy-soundcloud-3.0.2-dist \
  /nix/store/d0gsi40g80hym14wxzcy2lgg95y4h3n5-mopidy-musicbox-webclient-3.1.0 \
  /nix/store/37p08pczsk7zkrk7l2wglkdi2rmw44i8-python3.14-pykka-4.5.0-dist \
  /nix/store/iccsrn99p0g835ci2kxgpb2wblb800fc-mopidy-jellyfin-1.0.6-dist \
  /nix/store/p23b1a02lvb46ld5644lz4q3cd0ihkwr-mopidy-bandcamp-1.1.5 \
  /nix/store/fpbkf7r8yjik2lsgb5k7h047r5hnmc2c-mopidy-listenbrainz-0.3.0 \
  /nix/store/ils1209cm3xbwp4l7j9r7vbwcja8ir05-mopidy-scrobbler-2.0.1-dist \
  /nix/store/fc626j5s3a9qabcp2ahfw56xyak1kblj-mopidy-local-3.3.0 \
  /nix/store/05h0fh34abcrlrslhcv5982lq9nzpk1p-mopidy-musicbox-webclient-3.1.0-dist \
  /nix/store/fzfsk1b7qkfzjgbn3i2cid024gml1c69-mopidy-mpris-3.0.3-dist \
  /nix/store/zi59qh2kn4i92p8manjzlq7fk13v0x64-mopidy-youtube-3.7-dist \
  /nix/store/bhi9ks50cw5ikk1sxaz0i5nrig5n3fqy-python3.14-pykka-4.5.0 \
  /nix/store/hp0i1iwzz34nxambq50x6hv0w91ifrf8-mopidy-subidy-1.0.0 \
  /nix/store/7ldxpf2715mpzclwpw9vh04v68z0lr34-mopidy-iris-3.70.0-dist \
  /nix/store/rrchnvgkyp0bqycqn3a61qydll21cabm-mopidy-iris-3.70.0 \
  /nix/store/ln3wysv67841psfmkwwfh1dvl9wx7lzz-mopidy-muse-0.0.33 \
  /nix/store/mib44g35dasvvp9dgh8gqdv84cq0972v-python3.13-pykka-4.5.0-dist \
  /nix/store/vycw4vcrbdc5hn3f06i0lb3x0ah08a05-mopidy-scrobbler-2.0.1 \
  /nix/store/samyqj6g3r85dzykj6v4mi7pfv8zq0b3-mopidy-tunein-1.1.0 \
  /nix/store/a0wkkylpsrm3yycma9h6s9113krq0bg4-mopidy-soundcloud-3.0.2 \
  /nix/store/kzrybbxd8l99k7l6bfg0q3af7v1l3vxs-Mopidy-Tidal-0.3.12-dist \
  /nix/store/fzvcg5b9n9zcgnjxyz8hgphcy000p98f-mopidy-mpris-3.0.3 \
  /nix/store/2hgccss29jlikhf4mb80gwr114q82hhw-mopidy-jellyfin-1.0.6 \
  /nix/store/rh38mzl82nxan5z9fb4972xqyh8c71a1-mopidy-somafm-2.0.2-dist \
  /nix/store/b0k0n6y715cfcaa25nl2rqkxb3iv8lv9-mopidy-notify-0.2.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2hy79qb8cjdyrwlad7sqblvr1j41s057-Mopidy-Tidal-0.3.12 \
  /nix/store/fk6zgws8fh1hk7ipcq2map5hgrhz309j-mopidy-somafm-2.0.2-dist \
  /nix/store/v40vlpdsdn3lz8slyvkr8vjbk5fx1kd5-mopidy-bandcamp-1.1.5 \
  /nix/store/2qyxz0gb0af1qx67c6idh8hm9972yyg5-python3.14-pykka-4.5.0-dist \
  /nix/store/8ch3ccryw1092axfxx9gjcdqmvfig04a-mopidy-scrobbler-2.0.1-dist \
  /nix/store/9x80zjwykwa9rkbxv4k1804clbbh70f8-mopidy-listenbrainz-0.3.0 \
  /nix/store/2iar4kn3i48j14fsvxahjzx7v0qbd8lb-mopidy-mpd-3.3.0 \
  /nix/store/dg73kvjirm53ic5cpbnqdc278406jc88-mopidy-youtube-3.7-dist \
  /nix/store/isbd9yj8y2x0zl2491d7hxl2x2bc9ahd-mopidy-soundcloud-3.0.2 \
  /nix/store/87pgj43sm7ciry3ab115mkfwhkrp2klv-mopidy-jellyfin-1.0.6-dist \
  /nix/store/r2g3fsw8alq88v9ljz7hd3xs5pw3m47w-mopidy-somafm-2.0.2 \
  /nix/store/hsxd5m5j6xfsaxwgbl1khy2dzqnsw9p0-mopidy-iris-3.70.0-dist \
  /nix/store/afhvzii696md4fpsq1l01g7xnp22r6jh-Mopidy-Tidal-0.3.12-dist \
  /nix/store/pncx4nh0vkmqsx4ax8fq9y1dkrh352ha-python3.13-pykka-4.5.0 \
  /nix/store/vndcvqq366q7swz2rbwk380iw6p6xy5h-mopidy-ytmusic-0.3.9-dist \
  /nix/store/1xf08q6isf1znxxvpag9nyhzyh5l8dpy-mopidy-local-3.3.0 \
  /nix/store/7bd1dgl3mr1xl0x3fp6w9f9ymcj8dcpn-mopidy-ytmusic-0.3.9 \
  /nix/store/2aymsdyzdzy41pm65xkv3h0k85fp1jhp-mopidy-notify-0.2.2 \
  /nix/store/41pjdazyhhgc2cj4an16nama6w3rgshn-mopidy-muse-0.0.33 \
  /nix/store/g7sb1qyfz99qj081x8zqb837kw61nm6i-mopidy-mopify-1.7.3 \
  /nix/store/jq69hg8mxw2rm4hzd3ksv6nbqlvr4cvm-mopidy-mopify-1.7.3-dist \
  /nix/store/b5f74g42migklv8bcqwimxvs7ahsbvap-mopidy-podcast-3.0.1-dist \
  /nix/store/d1sgr14lx5mqkazwm944jf8aadynhd8l-mopidy-mpris-3.0.3-dist \
  /nix/store/6m9wcd5nhpf9p6sicm0faii268qka2i2-mopidy-podcast-3.0.1 \
  /nix/store/cyhwsqz1ph03h3m3na8zwlx2ya1hrv1q-mopidy-local-3.3.0-dist \
  /nix/store/j1wvlclpgqbjqawjj18ccc2k9wlzlcv8-python3.14-pykka-4.5.0 \
  /nix/store/gg713c97lb1q2r57wy02ab150zfg25gz-mopidy-tunein-1.1.0 \
  /nix/store/irf8p23z66jq52lp0xaahpbskk0djlj0-mopidy-tunein-1.1.0-dist \
  /nix/store/fnanhzvpzxsvv8mggqwi7sz5c82pvx0r-mopidy-subidy-1.0.0 \
  /nix/store/apra8jbli7rx7k1vpmml9r5fy6y9lyg4-mopidy-listenbrainz-0.3.0-dist \
  /nix/store/wmwgpnzl7bvdxixn73fx2fiqw0f9gq8b-mopidy-youtube-3.7 \
  /nix/store/0rr6bknlgdxnyrc1msd04a3ayphb8pqw-mopidy-bandcamp-1.1.5-dist \
  /nix/store/l8mlbqj6n6f5b5mprff8ffy5813pj1ln-mopidy-musicbox-webclient-3.1.0 \
  /nix/store/ikxd4kg66ppkiy19965igdhzfqg2m2g5-python3.13-pykka-4.5.0-dist \
  /nix/store/wrj4cwcajrnnmffsd5k6a3fgas6yknbn-mopidy-mpris-3.0.3 \
  /nix/store/12s0gx2xi8g1r2mgq0sp1jfrkqfvyzg5-mopidy-musicbox-webclient-3.1.0-dist \
  /nix/store/9hk2ijqa7s4xshhzbxwic6n252qf7l3v-mopidy-scrobbler-2.0.1 \
  /nix/store/qwymx1pbqy9f1c8dy6v2f7abjs5dfa39-mopidy-muse-0.0.33-dist \
  /nix/store/bpk0jygbrp8xlspc99z2w5qi5xji2vv7-mopidy-subidy-1.0.0-dist \
  /nix/store/sq15amj12rfc1vgm7jpqmwxqpkfl6h9f-mopidy-mpd-3.3.0-dist \
  /nix/store/kpplm2zys2vhgasvlkwr4ki696106px6-mopidy-soundcloud-3.0.2-dist \
  /nix/store/v374ic217dyxac3s1mdh0rn5rnhlv3ll-mopidy-jellyfin-1.0.6 \
  /nix/store/ldyrpzn6926h4r9vghqdkwc6dwcy6s7f-mopidy-notify-0.2.2-dist \
  /nix/store/mw1bbhj6ps5g23n0xz3w7n4m4bm9ad8w-mopidy-iris-3.70.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jh2dhv0fbx8rna6na11fhxs0bzih8s5f-mopidy-musicbox-webclient-3.1.0 \
  /nix/store/knx6rkd98y1ld53wp3mmykic5lm19180-mopidy-somafm-2.0.2 \
  /nix/store/mh3yp2chflivcs5jyjc5swqhmkjhlx2i-mopidy-scrobbler-2.0.1 \
  /nix/store/g8cmpynqbaykip9jvb47i1f70icb28py-mopidy-notify-0.2.2 \
  /nix/store/nwxb3n0hwx2m395d5kbk5yck1chkac2w-mopidy-jellyfin-1.0.6 \
  /nix/store/0ws97zh7sa69ny1ziqq8qblhrk1mx4m1-mopidy-youtube-3.7 \
  /nix/store/aypp558yf4bl5lp44haxaqpl10rjdsxv-mopidy-musicbox-webclient-3.1.0-dist \
  /nix/store/8n09fqz6ykrm153i7150fa5x6cscf1hv-mopidy-local-3.3.0-dist \
  /nix/store/rwpv3hrrs1kn3n3xp6fv02ypwhibb6yi-mopidy-tunein-1.1.0 \
  /nix/store/g9m645gw3smddw860hay7gskhb8g4ql5-mopidy-mopify-1.7.3 \
  /nix/store/arrw6l23qg32dhchq56x9ncipvxck0zd-mopidy-muse-0.0.33-dist \
  /nix/store/64qrk1bkndm3hdqkjh4rx0lmibm7fqf8-python3.14-pykka-4.5.0 \
  /nix/store/8708rg4ygzk14lgaf2z0scvzwlz10ykd-mopidy-subidy-1.0.0-dist \
  /nix/store/l7ali2lhxhy7z3djsy4lpx58jlkg5ff3-mopidy-scrobbler-2.0.1-dist \
  /nix/store/h9f0hsnkmzcja2hqmy8wa0xpj95wr9jm-mopidy-podcast-3.0.1 \
  /nix/store/z51h7kiccjk37k1fjsn7bc2dxglng342-python3.14-pykka-4.5.0-dist \
  /nix/store/25nzzcda39hk96rjasbhp3vw39398i01-mopidy-local-3.3.0 \
  /nix/store/1g2jxmmgk9gvjbcaq1zb40l7wnbm769s-mopidy-tunein-1.1.0-dist \
  /nix/store/qzyrxx9aav2vhij78vgpwlg1w890xdky-mopidy-jellyfin-1.0.6-dist \
  /nix/store/bhim6w1asxxvj5cfmqq86lb2knab4g4z-mopidy-youtube-3.7-dist \
  /nix/store/pr4n7hgis2wbhps895pmrvsnfw7zwvpy-mopidy-ytmusic-0.3.9-dist \
  /nix/store/qc5ga1srmaz9qfslw4wzvq8axgr9qrhh-mopidy-mpris-3.0.3 \
  /nix/store/pcfn6spqhxrahrzm5snhwysnq3295f51-mopidy-subidy-1.0.0 \
  /nix/store/mvjl9j06j8lx53nxdjq6kakq3n91arvn-mopidy-notify-0.2.2-dist \
  /nix/store/2qlfa7q3m8bw538y5k4hc5r45mk077m3-mopidy-mpd-3.3.0 \
  /nix/store/c7hrxxdi56mdq7p7zfjnwracwpd9m02i-mopidy-mpd-3.3.0-dist \
  /nix/store/igcpdikj4anflhy1zzfc4y5plzw45j3a-mopidy-bandcamp-1.1.5-dist \
  /nix/store/ax9nfdvx41wnvi2r3nr47xp0b1d7k5i2-mopidy-soundcloud-3.0.2-dist \
  /nix/store/aqf6qcmj5m7hiajnc5dbkbidvjsi7hjl-mopidy-mpris-3.0.3-dist \
  /nix/store/krspj7anrwmh1jbvmsmyba359mxmyxgc-mopidy-ytmusic-0.3.9 \
  /nix/store/dm6n3g50jp8glrhndh51ck1377mkxrjb-mopidy-listenbrainz-0.3.0 \
  /nix/store/rx1p2m594w2jf34f5dskc8vvi81bdbfj-mopidy-iris-3.70.0-dist \
  /nix/store/rvq6l9qqy3s167r4s7ygvrfi6x3mb3bj-python3.13-pykka-4.5.0 \
  /nix/store/33zqy2lzqa7ml9ma2yz2ifvncabhqxgz-mopidy-soundcloud-3.0.2 \
  /nix/store/s9a4pdvwx4is636cgv067v0j0bayb4gd-mopidy-iris-3.70.0 \
  /nix/store/s3hgll1inqcq2mf6cx6vi6bmiv7nx9sn-mopidy-somafm-2.0.2-dist \
  /nix/store/39rja7y43wk6firvrgvh7lcf01mc1wj6-mopidy-bandcamp-1.1.5 \
  /nix/store/xzs7rhqw2jy5dz042jqlfmxs71h55ai2-mopidy-listenbrainz-0.3.0-dist \
  /nix/store/v0wql6k984ynh6b060xzcr9yymswd54l-python3.13-pykka-4.5.0-dist \
  /nix/store/p3qw2nzs8czica3gxz3fa054pj0zq6aa-mopidy-podcast-3.0.1-dist \
  /nix/store/d4qaw22ahbick1gy7r4rrf4i5zigkb02-mopidy-mopify-1.7.3-dist \
  /nix/store/wlcyyix54m021h3iiq6yx7xi9hyshnba-mopidy-muse-0.0.33
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- mopidy-spotify (mopidyPackages.mopidy-spotify)

  :white_check_mark: 22 packages built:

- mopidy-bandcamp (mopidyPackages.mopidy-bandcamp)
- mopidy-listenbrainz (mopidyPackages.mopidy-listenbrainz)
- mopidy-local (mopidyPackages.mopidy-local)
- mopidy-mopify (mopidyPackages.mopidy-mopify)
- mopidy-mpd (mopidyPackages.mopidy-mpd)
- mopidy-mpris (mopidyPackages.mopidy-mpris)
- mopidy-muse (mopidyPackages.mopidy-muse)
- mopidy-musicbox-webclient (mopidyPackages.mopidy-musicbox-webclient)
- mopidy-notify (mopidyPackages.mopidy-notify)
- mopidy-podcast (mopidyPackages.mopidy-podcast)
- mopidy-jellyfin (mopidyPackages.mopidy-jellyfin)
- mopidy-somafm (mopidyPackages.mopidy-somafm)
- mopidy-soundcloud (mopidyPackages.mopidy-soundcloud)
- mopidy-iris (mopidyPackages.mopidy-iris)
- mopidy-tidal (mopidyPackages.mopidy-tidal)
- mopidy-tunein (mopidyPackages.mopidy-tunein)
- mopidy-subidy (mopidyPackages.mopidy-subidy)
- mopidy-ytmusic (mopidyPackages.mopidy-ytmusic)
- mopidy-scrobbler (mopidyPackages.mopidy-scrobbler)
- python313Packages.pykka
- python314Packages.pykka
- mopidy-youtube (mopidyPackages.mopidy-youtube)

---
### `aarch64-linux`

  :x: 1 package failed to build:

- mopidy-spotify (mopidyPackages.mopidy-spotify)

  :white_check_mark: 22 packages built:

- mopidy-bandcamp (mopidyPackages.mopidy-bandcamp)
- mopidy-listenbrainz (mopidyPackages.mopidy-listenbrainz)
- mopidy-local (mopidyPackages.mopidy-local)
- mopidy-jellyfin (mopidyPackages.mopidy-jellyfin)
- mopidy-mpd (mopidyPackages.mopidy-mpd)
- mopidy-mpris (mopidyPackages.mopidy-mpris)
- mopidy-muse (mopidyPackages.mopidy-muse)
- mopidy-musicbox-webclient (mopidyPackages.mopidy-musicbox-webclient)
- mopidy-notify (mopidyPackages.mopidy-notify)
- mopidy-podcast (mopidyPackages.mopidy-podcast)
- mopidy-iris (mopidyPackages.mopidy-iris)
- mopidy-somafm (mopidyPackages.mopidy-somafm)
- mopidy-soundcloud (mopidyPackages.mopidy-soundcloud)
- mopidy-subidy (mopidyPackages.mopidy-subidy)
- mopidy-tidal (mopidyPackages.mopidy-tidal)
- mopidy-tunein (mopidyPackages.mopidy-tunein)
- mopidy-mopify (mopidyPackages.mopidy-mopify)
- mopidy-ytmusic (mopidyPackages.mopidy-ytmusic)
- mopidy-scrobbler (mopidyPackages.mopidy-scrobbler)
- python313Packages.pykka
- python314Packages.pykka
- mopidy-youtube (mopidyPackages.mopidy-youtube)

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- mopidy-spotify (mopidyPackages.mopidy-spotify)
- mopidy-tidal (mopidyPackages.mopidy-tidal)

  :white_check_mark: 21 packages built:

- mopidy-bandcamp (mopidyPackages.mopidy-bandcamp)
- mopidy-iris (mopidyPackages.mopidy-iris)
- mopidy-jellyfin (mopidyPackages.mopidy-jellyfin)
- mopidy-listenbrainz (mopidyPackages.mopidy-listenbrainz)
- mopidy-local (mopidyPackages.mopidy-local)
- mopidy-mopify (mopidyPackages.mopidy-mopify)
- mopidy-mpd (mopidyPackages.mopidy-mpd)
- mopidy-mpris (mopidyPackages.mopidy-mpris)
- mopidy-muse (mopidyPackages.mopidy-muse)
- mopidy-musicbox-webclient (mopidyPackages.mopidy-musicbox-webclient)
- mopidy-notify (mopidyPackages.mopidy-notify)
- mopidy-podcast (mopidyPackages.mopidy-podcast)
- mopidy-scrobbler (mopidyPackages.mopidy-scrobbler)
- mopidy-somafm (mopidyPackages.mopidy-somafm)
- mopidy-soundcloud (mopidyPackages.mopidy-soundcloud)
- mopidy-subidy (mopidyPackages.mopidy-subidy)
- mopidy-tunein (mopidyPackages.mopidy-tunein)
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mopidy-ytmusic (mopidyPackages.mopidy-ytmusic)
- python313Packages.pykka
- python314Packages.pykka
