From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysigma: 2.4.0 -> 2.5.0
Date: Thu, 22 Oct 2026 04:31:11 +0000
Message-ID: <566001.c6332744751@nixpkgs.nixlore.dev>
In-Reply-To: <566001@nixpkgs.nixlore.dev>
References: <566001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566001#issuecomment-6332744751
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022043111.Sxa6L2uIfFfj-XNx59VD3o3OI_PsPRQCJX7TLdzu5XM@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566001`
Commit: [`63a0b495d71ece28194b4ba41750f85f8ac7648a`](https://github.com/NixOS/nixpkgs/commit/63a0b495d71ece28194b4ba41750f85f8ac7648a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/63a0b495d71ece28194b4ba41750f85f8ac7648a..pull/566001/head))
Merge: [`5b1d9a020e4ca62d9826650835350c4221cda0c3`](https://github.com/NixOS/nixpkgs/commit/5b1d9a020e4ca62d9826650835350c4221cda0c3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39722108155/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k3frvllwad4g3mhq4kwwsgjn7bx6l2dq-python3.14-pysigma-backend-qradar-0.3.3-dist \
  /nix/store/bpjvvjlisdvi8drgs93x7i20jc87xbch-python3.14-pysigma-pipeline-sysmon-2.0.0-dist \
  /nix/store/xj48z4k22gcl3a4caayr2ydlgwvjlkyg-python3.13-pysigma-pipeline-windows-2.0.1-dist \
  /nix/store/6cs98yw1iiwbxy9d5y5212sfw2sfbpj3-python3.13-pysigma-backend-loki-0.15.1 \
  /nix/store/6kfcbsb58ycjayqi24pxglbac1wn0hlg-python3.13-pysigma-backend-qradar-0.3.3 \
  /nix/store/j409whxxz8wf4yslxkgw54ppkv6jffs0-python3.13-pysigma-pipeline-sysmon-2.0.0 \
  /nix/store/wapzpikbb4mky2hdpi4777bmzhxsnls0-python3.14-pysigma-backend-elasticsearch-2.1.1-dist \
  /nix/store/a1np4j9dxlhv45j5qj6grbjb0n6r7jfi-python3.14-pysigma-1.5.1-dist \
  /nix/store/h3mxpn29vwpsw5972cxa8ds7cx8dyx1k-python3.13-pysigma-backend-elasticsearch-2.1.1-dist \
  /nix/store/bqm748r1zpfczphk83m7fn0cqi1vahxm-python3.14-pysigma-backend-splunk-2.1.0 \
  /nix/store/xmdh09maa1rl8sm30g51vxw9xbaic4bn-sigma-cli-3.1.0-dist \
  /nix/store/snqj9msy1zyg1v4ka31vvxxiw82g6y4m-python3.14-pysigma-pipeline-sysmon-2.0.0 \
  /nix/store/qd0mvackzabnjck3l5nnhl70qm7vjhpa-python3.13-pysigma-pipeline-windows-2.0.1 \
  /nix/store/6wp25xk2yiddbg0rg3iq53hxlrikhrwx-python3.14-pysigma-pipeline-windows-2.0.1-dist \
  /nix/store/w7dvxdj1qpjvvdj53kx7v1cs0zd30pxl-python3.13-pysigma-backend-qradar-0.3.3-dist \
  /nix/store/ywrvy0l11hcaq64nr8h8gj37mkb6kw1a-python3.14-pysigma-backend-opensearch-2.0.3-dist \
  /nix/store/7fx3jdif7vk8ysrmrvplqram6mbfy4hh-python3.14-pysigma-backend-loki-0.15.1-dist \
  /nix/store/9i0383pcgqf7wb4dshi62rgn5xp9x9ha-python3.13-pysigma-1.5.1-dist \
  /nix/store/b6qwmzzj8lgh1m3gkzm4ikqxflqkgla6-python3.14-pysigma-backend-opensearch-2.0.3 \
  /nix/store/fln2zwjncjdpg41z83c8jisgjdyj89iv-python3.14-pysigma-backend-insightidr-0.2.4-dist \
  /nix/store/d2hl5knpljz0z8iiphi0r9sgyir1bw09-python3.13-pysigma-backend-crowdstrike-3.0.0-dist \
  /nix/store/f1mkcm7bw5nqki3y67fl3wbyqijg9w6z-python3.13-pysigma-backend-splunk-2.1.0 \
  /nix/store/zr1f0077p9qm4dmgvn6n7r1inlcn452d-python3.13-pysigma-backend-opensearch-2.0.3-dist \
  /nix/store/d4dq6l8pl4iw5ncx7lxs6l9wkka1p61d-python3.14-pysigma-backend-qradar-0.3.3 \
  /nix/store/jqxrlp925511flwfq4h1kns7finmvrqw-python3.13-pysigma-backend-insightidr-0.2.4-dist \
  /nix/store/jv66qiahjji154p5fjxmwndjliyc9knw-python3.14-pysigma-backend-elasticsearch-2.1.1 \
  /nix/store/d11sjx0xqxpkg50qxzhj3gwja6230p7a-python3.14-pysigma-backend-crowdstrike-3.0.0 \
  /nix/store/rwrfx66xba3685pskpy752sbk9s5a35m-python3.13-pysigma-backend-splunk-2.1.0-dist \
  /nix/store/v7mp0jr1x2mqclg9ddr12vksq47ivmap-python3.13-pysigma-backend-loki-0.15.1-dist \
  /nix/store/6b93czx250wd0rjs9f1n3i7bf0k0740p-python3.14-pysigma-backend-insightidr-0.2.4 \
  /nix/store/xi1bqxssxh1467ac8w3rpiw3lmckxqvg-python3.13-pysigma-backend-insightidr-0.2.4 \
  /nix/store/6wq8xycssa65m1gmlzfyg7qjdcvdmk35-sigma-cli-3.1.0 \
  /nix/store/p5dx5y89sgy9y029g3mmmyfln45m4752-python3.13-pysigma-1.5.1 \
  /nix/store/grapvlm399kq9jvk8jc4qbz1yc87mn9g-python3.14-pysigma-backend-crowdstrike-3.0.0-dist \
  /nix/store/4dzd3l50zskpj82797m2i84ga91rwmbb-python3.14-pysigma-1.5.1 \
  /nix/store/n3k6ylh3356462g8jsybq82qbpym3cwa-python3.13-pysigma-pipeline-sysmon-2.0.0-dist \
  /nix/store/4b5gch6435rng4j83gip8qd73dy96ql8-python3.14-pysigma-backend-loki-0.15.1 \
  /nix/store/sgql74rp6kw80z4qxznyryvci5lflss3-python3.14-pysigma-pipeline-windows-2.0.1 \
  /nix/store/v5j5hywj7d4rndzym3xzqn7xl67rgsn0-python3.14-pysigma-backend-splunk-2.1.0-dist \
  /nix/store/rd2rax162frx9igfrb6jw5khsrxqf5sz-python3.13-pysigma-backend-crowdstrike-3.0.0 \
  /nix/store/ihn3n92nk9wfcgb931xj64hhi02whlw3-python3.13-pysigma-backend-elasticsearch-2.1.1 \
  /nix/store/brxjalprzd7cy7lmps28n9s85s2d63j6-python3.13-pysigma-backend-opensearch-2.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pgqk6rc6jydn02qa809kjyy1ryc7fqj6-python3.14-pysigma-backend-crowdstrike-3.0.0-dist \
  /nix/store/jqc8w4z5542ma55lrm2di9b3dhaiaq0y-python3.13-pysigma-backend-loki-0.15.1 \
  /nix/store/x18vb4ylqkv7ra8d54r1f1wcbyhnvr7m-python3.13-pysigma-backend-elasticsearch-2.1.1-dist \
  /nix/store/s47j4vplggbj32nlkbkdjybbbvz9wp1b-python3.14-pysigma-backend-splunk-2.1.0-dist \
  /nix/store/22rxvvirq2l23h16l72gyrfl109wy808-python3.13-pysigma-backend-qradar-0.3.3 \
  /nix/store/q9slqsbgxy5v9asnjb80i5i92dmsagmd-python3.14-pysigma-backend-loki-0.15.1-dist \
  /nix/store/igkxk9pq4abqf4kr9lf81zkhr9rw6ric-python3.14-pysigma-backend-splunk-2.1.0 \
  /nix/store/sa1fq3kyxk6pklydag5z1xlja2c21k9x-python3.13-pysigma-backend-crowdstrike-3.0.0 \
  /nix/store/2lw4qrxlvfkpxxzr9fnwxp9qim9rd2i8-python3.13-pysigma-1.5.1 \
  /nix/store/lxfgm57j1dddxhvf1z4pjgj69l0akig2-python3.13-pysigma-backend-loki-0.15.1-dist \
  /nix/store/xq8c9fyxbvjwbl5wiirib4z880zxv9vm-python3.14-pysigma-backend-elasticsearch-2.1.1 \
  /nix/store/zl2h59dvfzy382jhvcdbixkkh5d8qhw1-python3.14-pysigma-pipeline-windows-2.0.1-dist \
  /nix/store/lsmdh88bikcdyzypi7ycvbbf9rrfs68c-python3.14-pysigma-backend-loki-0.15.1 \
  /nix/store/w3a8wicz0gw1gijra2768cj8xs96c38i-python3.13-pysigma-backend-insightidr-0.2.4 \
  /nix/store/lkp9vkhq01skqdsdl0gmfsk7sxw375ns-python3.14-pysigma-pipeline-sysmon-2.0.0-dist \
  /nix/store/0v9d8g94ipvz4kna4ls9zmpbsm5p90wx-python3.13-pysigma-backend-opensearch-2.0.3-dist \
  /nix/store/xqmzi91kg0fsz9gmh4ixssx49v9kcnal-python3.13-pysigma-pipeline-windows-2.0.1 \
  /nix/store/02bw2bb5iqmqfkfh4hd29m8js48wxhqn-sigma-cli-3.1.0 \
  /nix/store/bs7ha42v3x2gigxjrnq2hazldb930p4k-python3.14-pysigma-backend-insightidr-0.2.4-dist \
  /nix/store/82niaamzmak4nb8rj07xsnnly66qbksw-python3.13-pysigma-pipeline-sysmon-2.0.0-dist \
  /nix/store/gvn28vnz4z8jwib2mcyk85wabc8z8dyp-python3.13-pysigma-backend-splunk-2.1.0 \
  /nix/store/s48q0gxhavmlqgvwk0dn8nywqv867qw1-python3.14-pysigma-pipeline-sysmon-2.0.0 \
  /nix/store/4i400cra9fcbpba0jm88bljds91gsha9-python3.14-pysigma-backend-insightidr-0.2.4 \
  /nix/store/n78zidvdm0c5a3knjrsq4xpgb4szbwz3-python3.13-pysigma-pipeline-windows-2.0.1-dist \
  /nix/store/y6qpn5rprd9k2c87jxys6203gpgbgzbp-python3.14-pysigma-pipeline-windows-2.0.1 \
  /nix/store/ag3ywd4a10vqnwf7fkdi4s9r7hbffcqz-python3.14-pysigma-backend-qradar-0.3.3 \
  /nix/store/bhlk2kmccwnq4jarijd3q35qqz5lj9r0-python3.13-pysigma-backend-elasticsearch-2.1.1 \
  /nix/store/c2icpqc7ppn10pr1csacf7n37k26dbc6-python3.14-pysigma-backend-opensearch-2.0.3-dist \
  /nix/store/01rpw3xgi9pabp9hmpb3vdkhbi4kgb06-sigma-cli-3.1.0-dist \
  /nix/store/yx12cjxn9mjvm22lkk1byzvm2bjp0gfr-python3.13-pysigma-pipeline-sysmon-2.0.0 \
  /nix/store/jpsya070s44p834rb64yk5xads3gy32v-python3.13-pysigma-backend-crowdstrike-3.0.0-dist \
  /nix/store/1rpwznyrz80ll843k7pcysqbfb7d9mmk-python3.13-pysigma-backend-qradar-0.3.3-dist \
  /nix/store/aw4l2z2yzsalhyyrkr498jcb4bhadzcc-python3.13-pysigma-backend-opensearch-2.0.3 \
  /nix/store/y6d4416mhjfq5vcxf2xvcxzbh05zdx0g-python3.13-pysigma-backend-insightidr-0.2.4-dist \
  /nix/store/4n9lqh34gcz4ifl2x0pv212lbclancr1-python3.14-pysigma-backend-opensearch-2.0.3 \
  /nix/store/n9ppxcm4ijli69lm4m0i8hjjdlw3wwwn-python3.14-pysigma-backend-elasticsearch-2.1.1-dist \
  /nix/store/b9k0vffz3bv1dv0xkaqi7jrsi9d6wkpj-python3.14-pysigma-backend-crowdstrike-3.0.0 \
  /nix/store/nx75ya7wmla28q6v4483lzb1l57a81si-python3.14-pysigma-1.5.1-dist \
  /nix/store/5iq3cf9an0clm88nkcab9n9r2ka6zpdf-python3.13-pysigma-backend-splunk-2.1.0-dist \
  /nix/store/dq6dkmrjny8sc99w0p6amkk4xjxxfdsa-python3.13-pysigma-1.5.1-dist \
  /nix/store/x96f3fsygzc36qwpnv9mj6xrv95xr72i-python3.14-pysigma-1.5.1 \
  /nix/store/6dixixy44fqyh96y65s16r4gy03njri2-python3.14-pysigma-backend-qradar-0.3.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/npsh69d75lvhmaq5fm7fvakwjsvykig2-python3.13-pysigma-backend-elasticsearch-2.1.1-dist \
  /nix/store/ahi6giwnw21pdnr88f9za8c7d69x1ckq-sigma-cli-3.1.0-dist \
  /nix/store/0j042x3z5xc9mk78l1dqj8sb0lzpjsj7-python3.14-pysigma-pipeline-sysmon-2.0.0 \
  /nix/store/rk1gy8s4kyq9k9fklck23nlsgy2lydg4-python3.14-pysigma-backend-insightidr-0.2.4 \
  /nix/store/6mxvw7fwyy55w86iz0bxv4mgf5y4qwny-python3.14-pysigma-backend-loki-0.15.1-dist \
  /nix/store/c68ifmar9jyy4jha7zim6md05cw4za6g-python3.13-pysigma-pipeline-sysmon-2.0.0 \
  /nix/store/jjzys53b0i8rsyddsfp3iddmpn12x1b1-python3.13-pysigma-backend-loki-0.15.1 \
  /nix/store/a4wj9ryvlq06q3kpb5q4jmk11akydwwl-python3.13-pysigma-backend-elasticsearch-2.1.1 \
  /nix/store/vkx4j1vpf7z6lcc41qzf721sp5dxh8b6-python3.14-pysigma-1.5.1-dist \
  /nix/store/vxvfwkh7z3nqb36g1fbswfjwxmvy2186-python3.13-pysigma-pipeline-windows-2.0.1-dist \
  /nix/store/w94br9snrzw34rj4ah30jmk89yzi12ys-python3.14-pysigma-backend-crowdstrike-3.0.0-dist \
  /nix/store/dh2jcx8ixx9p0jn14qr7760dwxqy8328-python3.13-pysigma-backend-splunk-2.1.0 \
  /nix/store/zsydq013mmy4qnfs3n0cqy9yz4cvj08k-python3.14-pysigma-backend-qradar-0.3.3 \
  /nix/store/2ry7zc3wjfrhqzgyifr607xilxijjdch-python3.14-pysigma-backend-opensearch-2.0.3 \
  /nix/store/if2k9p0dmkqg41fgdmknpnz1s0p2ln9p-python3.14-pysigma-backend-splunk-2.1.0-dist \
  /nix/store/0m4a65j2v8bjckj87drjw01xzkwghnsy-python3.13-pysigma-pipeline-windows-2.0.1 \
  /nix/store/bik98inszfsyb3x7759ii943xn2izbh9-python3.13-pysigma-backend-qradar-0.3.3 \
  /nix/store/s2m5zjy2hr2qci06gk0mqsbg84aah9fx-python3.13-pysigma-backend-loki-0.15.1-dist \
  /nix/store/v76kzrjp8mz1kgy1pdhz2z6qhgz307ij-python3.13-pysigma-backend-opensearch-2.0.3 \
  /nix/store/vla9sxd811zw0x55xznr9b0hspv83qxq-python3.14-pysigma-backend-elasticsearch-2.1.1-dist \
  /nix/store/p6fq47d81rlyqhp954palc71fx627yq8-python3.14-pysigma-backend-insightidr-0.2.4-dist \
  /nix/store/rlg8mqr8x84wggv29ng52mfaznd1sj1s-python3.14-pysigma-pipeline-windows-2.0.1-dist \
  /nix/store/n9im3jwk2vv8y020am1s6lqqjivjsn3f-python3.14-pysigma-backend-splunk-2.1.0 \
  /nix/store/jn4s27h5k0vwqcbwkkf00rgz8vvq72ff-python3.14-pysigma-backend-opensearch-2.0.3-dist \
  /nix/store/mnp2y3b97av6s6ldvi6w1s2803h03bjl-python3.14-pysigma-backend-loki-0.15.1 \
  /nix/store/2bbfvf5a9fg3vl7nr18zk15mwl34lc1f-python3.14-pysigma-1.5.1 \
  /nix/store/2xi96a1vcgramhx5v1haz7rkj372fgf3-python3.13-pysigma-backend-qradar-0.3.3-dist \
  /nix/store/g2xh8sh2xqzc0yajq8nrxssz0nxvssv2-python3.14-pysigma-backend-crowdstrike-3.0.0 \
  /nix/store/dyy2fby58x2gqx544sx3znqi21apvkmi-python3.13-pysigma-1.5.1-dist \
  /nix/store/mjv4diy60lk39zryw0yzw5fgh7zclki5-python3.14-pysigma-backend-elasticsearch-2.1.1 \
  /nix/store/w4xy8fqaz6r8a2hffmz9rckybiw5jljp-python3.13-pysigma-backend-crowdstrike-3.0.0-dist \
  /nix/store/wm34lhkc7drbw59k00pcck8qa0dp3yfd-python3.13-pysigma-backend-crowdstrike-3.0.0 \
  /nix/store/rk8i4pcavyasmyp2w6m4nj9cp46h5z1w-python3.14-pysigma-backend-qradar-0.3.3-dist \
  /nix/store/8lx18k1yp91smqm76blnn379207vbrm9-python3.13-pysigma-backend-insightidr-0.2.4 \
  /nix/store/id0y1j2l008kbv690vw9fcjm2ha6rjsh-python3.14-pysigma-pipeline-sysmon-2.0.0-dist \
  /nix/store/imsjqsls6vdksmambgj72d9yppzzfbz2-python3.13-pysigma-pipeline-sysmon-2.0.0-dist \
  /nix/store/x22c8xlnwdw7qvzrf2659ygbkfnyq0y8-python3.13-pysigma-backend-splunk-2.1.0-dist \
  /nix/store/llhvmsi75a3c5ymqdnm6rj8mp54jlz3f-python3.13-pysigma-1.5.1 \
  /nix/store/y9m56w1syym0kvbyqz6c55vnnw29yn2w-python3.13-pysigma-backend-insightidr-0.2.4-dist \
  /nix/store/miv4z1wgfk1zfjk8gz9nk2zc96481dpg-sigma-cli-3.1.0 \
  /nix/store/linsl3bpyf2qlw0z1j6lbkyphxdnn4wd-python3.13-pysigma-backend-opensearch-2.0.3-dist \
  /nix/store/hha3klkm9ni7yppk41nqw6s165xd054k-python3.14-pysigma-pipeline-windows-2.0.1
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.pysigma-backend-sqlite
- python314Packages.pysigma-backend-sqlite

  :white_check_mark: 21 packages built:

- python313Packages.pysigma
- python313Packages.pysigma-backend-elasticsearch
- python313Packages.pysigma-backend-loki
- python313Packages.pysigma-backend-opensearch
- python313Packages.pysigma-backend-qradar
- python313Packages.pysigma-backend-splunk
- python313Packages.pysigma-pipeline-sysmon
- python313Packages.pysigma-pipeline-windows
- python313Packages.pysigma-backend-insightidr
- python313Packages.pysigma-backend-crowdstrike
- python314Packages.pysigma
- python314Packages.pysigma-backend-crowdstrike
- python314Packages.pysigma-backend-loki
- python314Packages.pysigma-backend-elasticsearch
- python314Packages.pysigma-backend-opensearch
- python314Packages.pysigma-backend-qradar
- python314Packages.pysigma-pipeline-sysmon
- python314Packages.pysigma-pipeline-windows
- python314Packages.pysigma-backend-insightidr
- python314Packages.pysigma-backend-splunk
- sigma-cli

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.pysigma-backend-sqlite
- python314Packages.pysigma-backend-sqlite

  :white_check_mark: 21 packages built:

- python313Packages.pysigma
- python313Packages.pysigma-backend-insightidr
- python313Packages.pysigma-backend-loki
- python313Packages.pysigma-backend-crowdstrike
- python313Packages.pysigma-backend-qradar
- python313Packages.pysigma-backend-splunk
- python313Packages.pysigma-pipeline-sysmon
- python313Packages.pysigma-pipeline-windows
- python313Packages.pysigma-backend-elasticsearch
- python313Packages.pysigma-backend-opensearch
- python314Packages.pysigma
- python314Packages.pysigma-backend-elasticsearch
- python314Packages.pysigma-backend-loki
- python314Packages.pysigma-backend-opensearch
- python314Packages.pysigma-backend-qradar
- python314Packages.pysigma-backend-splunk
- python314Packages.pysigma-pipeline-sysmon
- python314Packages.pysigma-pipeline-windows
- python314Packages.pysigma-backend-crowdstrike
- python314Packages.pysigma-backend-insightidr
- sigma-cli

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.pysigma-backend-sqlite
- python314Packages.pysigma-backend-sqlite

  :white_check_mark: 21 packages built:

- python313Packages.pysigma
- python313Packages.pysigma-backend-crowdstrike
- python313Packages.pysigma-backend-elasticsearch
- python313Packages.pysigma-backend-insightidr
- python313Packages.pysigma-backend-loki
- python313Packages.pysigma-backend-opensearch
- python313Packages.pysigma-backend-qradar
- python313Packages.pysigma-backend-splunk
- python313Packages.pysigma-pipeline-sysmon
- python313Packages.pysigma-pipeline-windows
- python314Packages.pysigma
- python314Packages.pysigma-backend-crowdstrike
- python314Packages.pysigma-backend-elasticsearch
- python314Packages.pysigma-backend-insightidr
- python314Packages.pysigma-backend-loki
- python314Packages.pysigma-backend-opensearch
- python314Packages.pysigma-backend-qradar
- python314Packages.pysigma-backend-splunk
- python314Packages.pysigma-pipeline-sysmon
- python314Packages.pysigma-pipeline-windows
- sigma-cli
