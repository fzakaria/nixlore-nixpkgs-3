From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closurecompiler: 20260804 -> 20261216
Date: Fri, 23 Oct 2026 06:29:48 +0000
Message-ID: <556780.c6358947702@nixpkgs.nixlore.dev>
In-Reply-To: <556780@nixpkgs.nixlore.dev>
References: <556780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556780#issuecomment-6358947702
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023062948.iRZLGnDnS5G3m7Isyr9Huus97wfBaByTOtgsmjobH6A@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 556780`
Commit: [`773cbcd82b5ebb85900806c4528c40df52877be9`](https://github.com/NixOS/nixpkgs/commit/773cbcd82b5ebb85900806c4528c40df52877be9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/773cbcd82b5ebb85900806c4528c40df52877be9..pull/556780/head))
Merge: [`97369bb25de899f0c24fd27b47935ff3d4e346dc`](https://github.com/NixOS/nixpkgs/commit/97369bb25de899f0c24fd27b47935ff3d4e346dc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39907303564/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9x0gxg4jl66pj8r789b26j468vsn63kj-faust-benchmark-tools-2.85.9 \
  /nix/store/1cn8hc5mx7bwyy1jmam6kkb91l514k7d-MBdistortion-1.1.1 \
  /nix/store/gh3hzjd48gskh7abf3pa8q5ak7wxj8lf-closure-compiler-20261015 \
  /nix/store/kxhagpnmz7xs14jjjzvjvlzaa7x802qk-VoiceOfFaust-1.1.7 \
  /nix/store/x8jczzcp8ah9rgnc4dvp038c7n5n9915-faust-physicalmodeling-2.88.0 \
  /nix/store/jrya7md3rrw8r8dyp5fyb3pmfnjzh57s-faust2firefox-2.85.9 \
  /nix/store/cf28pl8mnypcywcydx6vkvdcrg6jpqxh-faust2sc.py-2.85.9 \
  /nix/store/a8zjgxmxn1arq1hqjqgjczg5xqpjy0rg-moospace-0-unstable-2020-06-10 \
  /nix/store/6fffpiz89z41fp2xia5qnjxxdb09m5bi-faust2alqt-2.85.9 \
  /nix/store/ixk61m1drs8scgmk8pj4ixj0rskm23cy-kapitonov-plugins-pack-1.2.1 \
  /nix/store/1xgzagkq8qvafsy2hd8hi5mjp4ym8fnr-mephisto-0.18.2 \
  /nix/store/sy8fg097c0fkqrqhl1g3a8m97689n0c3-LazyLimiter-0.3.2 \
  /nix/store/xz2ljzl2m2cpxag704wpmz8ivqrprxrr-faust2jackrust-2.85.9 \
  /nix/store/9nbjj8ps703jqrmh3b6j6c96li9hwa7m-Tambura-1.0 \
  /nix/store/ppygrvpncp6wq5cwwmax2syv7jbv55q3-faust2jaqt-2.85.9 \
  /nix/store/swqd46f1l2ysj0bn8k5kf6l5i5fwx2pk-faustCompressors-1.2 \
  /nix/store/9982jzr6cbflp04jrd3s2ag7rdm7lxsf-faust-2.85.9 \
  /nix/store/k4001vmj4q92jscgjs41nvv6641gm7wa-faust2csound-2.85.9 \
  /nix/store/jm2gn1nr58z66hqbxg52gyr2k84z121c-emscripten-6.0.9 \
  /nix/store/chibcvr07szry1x8zq6cv17sqkvlx88r-CompBus-1.1.1 \
  /nix/store/9fh1vl1p2am91qdqrgfgm03szg20gp82-faust2ladspa-2.85.9 \
  /nix/store/glffar6cfwabfrzm0ikwcng45plhn34l-RhythmDelay-2.1 \
  /nix/store/9ivrh1xjw0gyis480gj93sp3dq81wy0n-faust2sndfile-2.85.9 \
  /nix/store/p161m844a5q3vw9ap9r1jaip693r6rr3-pluginUtils-1.1 \
  /nix/store/i85qhpw9m44ii51h1znssh7l1d4yqqm2-shelfMultiBand-0.6.1 \
  /nix/store/hsndpnabwjb018xpszvpfw592rwmav2p-faust2jack-2.85.9 \
  /nix/store/2f33bqackwdcab516w7057gwrzz0nsy0-faust2lv2-2.85.9 \
  /nix/store/kriz2wz2ak7kqjzqajdzf3ysw6wnqnzc-CharacterCompressor-0.3.3 \
  /nix/store/szdabpv0zfwscmv861f9y6q3zdjh1dli-constant-detune-chorus-0.1.3 \
  /nix/store/zalnv95phil7czrdxbpgy88rbfg97agl-faustlive-2.5.19
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4agmbwg6hm803c8kbmjd65dghy36idig-constant-detune-chorus-0.1.3 \
  /nix/store/d7nv29qd020320i0hhi591hayv8mgbx6-MBdistortion-1.1.1 \
  /nix/store/bhzz39fp05zx67y5drb7bsrbz287mkzy-RhythmDelay-2.1 \
  /nix/store/bsidfb5zy9z7bisj368252v6acx1glli-LazyLimiter-0.3.2 \
  /nix/store/x2mpjx62y8q99bsm5gj6h2vzn5dbsiap-moospace-0-unstable-2020-06-10 \
  /nix/store/q6lza7aafj9ypl49kb9xrshdf1mb8091-Tambura-1.0 \
  /nix/store/dsqkk93pp1zxf546iy34w9vmi2a39xi5-faust-physicalmodeling-2.88.0 \
  /nix/store/jc0n0xhj7sclfrr4p5c1yfvq54hwwg77-faust2csound-2.85.9 \
  /nix/store/fda8zw73fn7vhd1kydss2pif41dm6lw5-faustCompressors-1.2 \
  /nix/store/21c8ayskjyhs70jb3vaj4c82r07clkyf-closure-compiler-20261015 \
  /nix/store/y0sjgfjk9zc8577sqfnrm49c3x7vjvvy-faust2jack-2.85.9 \
  /nix/store/ayckjy88afpm1wawjak82v1lrgx1a152-faust2jackrust-2.85.9 \
  /nix/store/8cikd1zybkqdsi0q82d09gccia2dw68g-faust2sndfile-2.85.9 \
  /nix/store/jq5x9ww17fj95qva95i65izjp12x6qrj-faust2alqt-2.85.9 \
  /nix/store/s1wvxnljhkqkskz4vh34f5bkdvdcfv8n-pluginUtils-1.1 \
  /nix/store/6nfylfdvl6n529ffbayzd82rdzn1mj5s-faust2ladspa-2.85.9 \
  /nix/store/q3l2zgw2b7j4hy3adgplkpmm2ifa70q3-faust2sc.py-2.85.9 \
  /nix/store/jf96zpsl9nrr1bvgzmrw1s72zaz3kjgn-shelfMultiBand-0.6.1 \
  /nix/store/faggw33r4cn4v96lsvfwhdcp4i41cr2l-kapitonov-plugins-pack-1.2.1 \
  /nix/store/bkldqyjrsf7yfmyd8w03v9wh6l7bk61q-faust-2.85.9 \
  /nix/store/h717zc9r4hvklz87i85rgrj61y67m1r9-mephisto-0.18.2 \
  /nix/store/xynp1rqsksdzjk3y1cijrms2mi6z2f7k-faust2lv2-2.85.9 \
  /nix/store/38wdh38rb2mnxc6yby2fqfjl84xwcmhw-CharacterCompressor-0.3.3 \
  /nix/store/h9xnxam639jwn4ch0a3f1yxkqj7hjlxr-emscripten-6.0.9 \
  /nix/store/l6xw8bhghda86ngyib38j03m7iy4562x-CompBus-1.1.1 \
  /nix/store/cr2nwv0w2mli72r0f0vvm9da7qrr4hig-faust2jaqt-2.85.9 \
  /nix/store/wg3jac1alzinbza454y7472fwy96vc4w-faust-benchmark-tools-2.85.9 \
  /nix/store/bsq7j9ia6kw102192sfvrr5qax27ndzf-faust2firefox-2.85.9 \
  /nix/store/hsp88z5qv3b8gwiwq94kik04c4kcp2fj-faustlive-2.5.19
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cc7v0ws9ncw7kd29rzidjmvjqj4gq7rh-closure-compiler-20261015 \
  /nix/store/dgsj08bgiayk1ciqx1cdiq2j3is9dp9c-emscripten-6.0.9 \
  /nix/store/imdmbx47r7c0h0fj5hvsjd4baj94awii-faust2firefox-2.85.9 \
  /nix/store/qjg2grdmf45v3llrjygj13ppxmyg61ma-faust-2.85.9
```
---
### `x86_64-linux`

  :white_check_mark: 30 packages built:

- closurecompiler
- emscripten
- faust (faust2)
- faust-benchmark-tools
- faust2csound
- faust2alqt
- faust-physicalmodeling
- faust2jackrust
- faust2jaqt
- faust2ladspa
- faust2lv2
- faust2firefox
- faust2sndfile
- faustlive
- kapitonov-plugins-pack
- magnetophonDSP.CharacterCompressor
- magnetophonDSP.CompBus
- magnetophonDSP.ConstantDetuneChorus
- magnetophonDSP.LazyLimiter
- magnetophonDSP.MBdistortion
- magnetophonDSP.RhythmDelay
- faust2jack
- magnetophonDSP.faustCompressors
- magnetophonDSP.VoiceOfFaust
- magnetophonDSP.shelfMultiBand
- moospace
- open-music-kontrollers.mephisto
- tambura
- magnetophonDSP.pluginUtils
- faust2sc

---
### `aarch64-linux`

  :white_check_mark: 29 packages built:

- closurecompiler
- emscripten
- faust (faust2)
- faust-benchmark-tools
- faust2csound
- faust2alqt
- faust2firefox
- faust-physicalmodeling
- faust2jaqt
- faust2ladspa
- faust2lv2
- faust2jackrust
- faust2sndfile
- faustlive
- kapitonov-plugins-pack
- magnetophonDSP.CharacterCompressor
- magnetophonDSP.CompBus
- magnetophonDSP.ConstantDetuneChorus
- magnetophonDSP.LazyLimiter
- magnetophonDSP.MBdistortion
- magnetophonDSP.RhythmDelay
- magnetophonDSP.faustCompressors
- magnetophonDSP.pluginUtils
- magnetophonDSP.shelfMultiBand
- moospace
- open-music-kontrollers.mephisto
- tambura
- faust2jack
- faust2sc

---
### `aarch64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- emscriptenPackages.libxml2
- faust-benchmark-tools
- faust2jackrust
- faust2ladspa
- faust2lv2
- faust2sndfile

  :white_check_mark: 4 packages built:

- closurecompiler
- emscripten
- faust (faust2)
- faust2firefox
