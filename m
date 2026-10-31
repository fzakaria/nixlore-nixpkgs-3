From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closurecompiler: 20260804 -> 20261216
Date: Sat, 31 Oct 2026 06:57:16 +0000
Message-ID: <556780.c6540337348@nixpkgs.nixlore.dev>
In-Reply-To: <556780@nixpkgs.nixlore.dev>
References: <556780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556780#issuecomment-6540337348
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031065716.Z_C2M2sk0QgNORYdSELpWEH6rKfiSZQzeXEddwTIJDo@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 556780`
Commit: [`26dc84d45d38ae01f918c807a7980d6e04ee7515`](https://github.com/NixOS/nixpkgs/commit/26dc84d45d38ae01f918c807a7980d6e04ee7515) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/26dc84d45d38ae01f918c807a7980d6e04ee7515..pull/556780/head))
Merge: [`8fc6c856babb0fd295efa65d6cb2fe3b8b9a2e50`](https://github.com/NixOS/nixpkgs/commit/8fc6c856babb0fd295efa65d6cb2fe3b8b9a2e50)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41174841996/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ibaxj62f2nbpvs1s0749f6k412pg6n6h-constant-detune-chorus-0.1.3 \
  /nix/store/6hwc96a0m8s0gpiqwi52lv2kmis12rh1-MBdistortion-1.1.1 \
  /nix/store/ll4ykc0fizwy1hsjkzzwsib3z2c5wsca-mephisto-0.18.2 \
  /nix/store/f6idi2s2fidxhyg1zs4j110npjw6890r-faustCompressors-1.2 \
  /nix/store/khf5nsjbzhz88kbmis9zy098hwbhv5sz-closure-compiler-20261028 \
  /nix/store/mn688b6gssb6jh293vvgv8zhy6l5lqra-RhythmDelay-2.1 \
  /nix/store/nhkhhdg807m45zmqy8yfs2pqr16ijfgy-kapitonov-plugins-pack-1.2.1 \
  /nix/store/wykz700166bjvc7mj3smkrr5l2bzhvvq-moospace-0-unstable-2020-06-10 \
  /nix/store/nj94nrhd64y57d0vg0gc6pl2lkb3qkz6-shelfMultiBand-0.6.1 \
  /nix/store/srf317zc2mgv10v27kcmf6blfhzfjs8f-faust2sc.py-2.85.9 \
  /nix/store/5daw755y9c7bc5k4qmm2nx0kwq554axg-faust-2.85.9 \
  /nix/store/ww4kxhz6g97xmdwnhzqmfymwl42mpx6i-faust2jack-2.85.9 \
  /nix/store/blcdjfyrmc3a50xg68qgny8cc339mwqm-faust-benchmark-tools-2.85.9 \
  /nix/store/i7dp5pwq9358gphd638l0d00rsraz9rl-faust2sndfile-2.85.9 \
  /nix/store/9yysywadkn2303yxz1ls34wrv4vfgi93-Tambura-1.0 \
  /nix/store/4xjylvhf9cfi68h8pjbrhrywyi26aib9-CompBus-1.1.1 \
  /nix/store/w21jb6p5w8zv0hbk1majrnqqzfy5xnzd-faust2csound-2.85.9 \
  /nix/store/immyz58fj62rnrhqk2d0h36agysk7ssv-CharacterCompressor-0.3.3 \
  /nix/store/w407f5b9f44kmci6h8sjqff74bi3dvbx-pluginUtils-1.1 \
  /nix/store/s0i5azmll48zfv9fns5jf34qws23m3ah-LazyLimiter-0.3.2 \
  /nix/store/nrjsy5339cmjwi127bxdw2qjpglqd9f7-faust-physicalmodeling-2.88.0 \
  /nix/store/j3k6kvsi8xi17z1s61xy58d94lc35qf6-VoiceOfFaust-1.1.7 \
  /nix/store/8i3y1zmb1wfkabgqg6z5i1s6ici6i3lb-faust2ladspa-2.85.9 \
  /nix/store/aqlhcwars2niwp6c3f5z6qj0bmpsbppp-faustlive-2.5.19 \
  /nix/store/sjmz10a3n5daaz445d8la61v5qz9mlrw-faust2firefox-2.85.9 \
  /nix/store/qgvsz24zcckxzh9w7vzn7qnwxjp2syzr-faust2lv2-2.85.9 \
  /nix/store/vgh3f5mi5xzxmvv44yr624f9y4hyxkam-faust2jaqt-2.85.9 \
  /nix/store/sc87bqy13yk9ymqv7kpyicmxsqa1pj2q-emscripten-6.0.9 \
  /nix/store/pg5v554j8ls1x4izyr40j52nkqqvgcvw-faust2alqt-2.85.9 \
  /nix/store/58jfhskzsqk8fsk1vi154a6c8daarzvh-faust2jackrust-2.85.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/phzjl464ar4l6smzmis7g38zpzfb6j1p-mephisto-0.18.2 \
  /nix/store/gish19m81qpxjharad268l1wrgwp3nsw-CharacterCompressor-0.3.3 \
  /nix/store/p4xjswq1x7sgj579gr8h50pyfh1dfhjn-shelfMultiBand-0.6.1 \
  /nix/store/c3n56f1yl1lzrj1rflym38wq5gfkn0pg-kapitonov-plugins-pack-1.2.1 \
  /nix/store/fj50vx4l62i04yhg34mg1qh6ayqrhznk-faust-benchmark-tools-2.85.9 \
  /nix/store/rqy5hqvk0kk7cqhyl0bm2hlx2gpbwdql-moospace-0-unstable-2020-06-10 \
  /nix/store/adf9jgmxx07vd2aq3zvyb5qbhn65zaby-constant-detune-chorus-0.1.3 \
  /nix/store/sb95fj9cr4zdn1cv8nahz9nwig0flc36-faust2firefox-2.85.9 \
  /nix/store/54150yb8ms098vxw3j3plrknjrbjzbcg-faust2lv2-2.85.9 \
  /nix/store/w5zi108lbnrz4vl6clqichaxlfq4srm4-faust2alqt-2.85.9 \
  /nix/store/mys6pi2vyjxrmvjhd2ls3s7m9gry20pr-faustlive-2.5.19 \
  /nix/store/v9kcy62n54pb59w6kij87n58p7fqmvpc-faust-physicalmodeling-2.88.0 \
  /nix/store/ak1cc1m9qhgy08ipyi9syc2q2021gbwd-pluginUtils-1.1 \
  /nix/store/kh0yz3f4w6g3a66br2kd41r4rhvwzz6w-Tambura-1.0 \
  /nix/store/f2kqjgfy82gwcjiz43vajzzndbbhcmv4-RhythmDelay-2.1 \
  /nix/store/l4k068mfswbq3fqpkcb6k7n4c6z056lc-faust2csound-2.85.9 \
  /nix/store/vxqaqq8vpmb34j6mawxgvs4j1h9qsi42-faust2ladspa-2.85.9 \
  /nix/store/w7d8v762hri2v7hnj2z7rryk745bjdqc-faustCompressors-1.2 \
  /nix/store/qbi8lbihcf2lgn9k5j0im0zs2i3jmg4c-closure-compiler-20261028 \
  /nix/store/s68jmv0w2r2nbplldv1903i891vgyyy0-faust2sc.py-2.85.9 \
  /nix/store/181hs473l3hj8l87xm6xc6xlh0r5jvx8-CompBus-1.1.1 \
  /nix/store/vdsddrv9535b79br8wbxajzafcm4j0w3-faust2jackrust-2.85.9 \
  /nix/store/6vz645kdrisklhnggp0zakbv1q04apys-faust-2.85.9 \
  /nix/store/wh3akh357pbzb4gyh3dpw6la84gfncjm-faust2jack-2.85.9 \
  /nix/store/p72sfp7bym75hkca6fn88xg78262dyn6-LazyLimiter-0.3.2 \
  /nix/store/3n9wvnc2cc5xk0rc99zk44nycmypdrzg-emscripten-6.0.9 \
  /nix/store/2za4k176cdnhwrbvh8dk8czpk5pfkxyz-MBdistortion-1.1.1 \
  /nix/store/qa03ihn092n69s0hazy2hshljns9y817-faust2jaqt-2.85.9 \
  /nix/store/39mamrl0si60kk94qs7lyxi1asf93i4n-faust2sndfile-2.85.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mqm5363hwmpwjgyz1kc3qbbsq8ra0rly-closure-compiler-20261028 \
  /nix/store/maa6y5vyrbk3l45kb783xcdy1qc9sz8j-emscripten-6.0.9 \
  /nix/store/8i4ygzhd8dv1zs3afl1bk1wydidha2nl-faust2firefox-2.85.9 \
  /nix/store/hrdygysr1smq19kxnn65f0drkmw4bv3q-faust-2.85.9 \
  /nix/store/aya5zbh8rpzif9n72qwp9xg6x8dlq8h0-faust2jackrust-2.85.9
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
- faust2firefox
- faust2jackrust
- faust2jaqt
- faust-physicalmodeling
- faust2lv2
- faust2ladspa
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
- magnetophonDSP.pluginUtils
- magnetophonDSP.shelfMultiBand
- moospace
- magnetophonDSP.VoiceOfFaust
- tambura
- open-music-kontrollers.mephisto
- faust2sc

---
### `aarch64-linux`

  :white_check_mark: 29 packages built:

- closurecompiler
- emscripten
- faust (faust2)
- faust-benchmark-tools
- faust2csound
- faust2firefox
- faust2alqt
- faust2jackrust
- faust-physicalmodeling
- faust2ladspa
- faust2lv2
- faust2jaqt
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

  :x: 5 packages failed to build:

- emscriptenPackages.libxml2
- faust-benchmark-tools
- faust2ladspa
- faust2lv2
- faust2sndfile

  :white_check_mark: 5 packages built:

- closurecompiler
- emscripten
- faust (faust2)
- faust2firefox
- faust2jackrust
