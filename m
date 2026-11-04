From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bracex: 3.2.2 -> 3.4
Date: Wed, 04 Nov 2026 22:14:36 +0000
Message-ID: <538875.c6643492067@nixpkgs.nixlore.dev>
In-Reply-To: <538875@nixpkgs.nixlore.dev>
References: <538875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538875#issuecomment-6643492067
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104221436.Uu9JroEEIL-hZHzlKj7nHWf-6eCaKt06OwPtfmpz-wI@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 538875`
Commit: [`5e49bd1ebc950423445de064098e2958c0f3789e`](https://github.com/NixOS/nixpkgs/commit/5e49bd1ebc950423445de064098e2958c0f3789e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5e49bd1ebc950423445de064098e2958c0f3789e..pull/538875/head))
Merge: [`6aecaa41ef2297108c4f8bed592683cb38425b03`](https://github.com/NixOS/nixpkgs/commit/6aecaa41ef2297108c4f8bed592683cb38425b03)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41906591287/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k3y1l30ywqp0wazkhwpfrcz894v98hf3-incus-lts-7.0.2-agent_loader \
  /nix/store/srhnfygm4vy606lm1y5hl0c8xyiwdvy7-python3.14-pycasbin-2.8.0 \
  /nix/store/1whz083lglv45f99l0llfvqq6vc9717l-python3.14-bump-my-version-1.7.0-dist \
  /nix/store/nhiz77w3cy2pw08idbl8cv9s1cvgdy1s-python3.13-mkdocs-awesome-nav-3.3.0 \
  /nix/store/bnabxv9dsylvfhlxc5kxcf3rnj198h4p-python3.13-pyspelling-2.12.1 \
  /nix/store/ahc26g9n9nhk9mjykm85r2dv6vcappp7-python3.13-wcmatch-10.2.1-dist \
  /nix/store/8d6pzvb227prj8ir4mifnlw4w0m9dmfq-python3.13-mkdocs-include-markdown-plugin-7.3.0 \
  /nix/store/xr00ry21qw87l6ck3j9f3ndmlpdwfqby-python3.14-mkdocs-include-markdown-plugin-7.3.0-dist \
  /nix/store/2zgzkrpynpyvdwr3q7pzva3xkyx7dp0w-jj-vine-0.5.4 \
  /nix/store/0b7gr7pakws342s287cnagflrq3v7mnm-python3.14-molecule-26.8.0-dist \
  /nix/store/457ibhw2phdklp0mfpfwrk3hyv0dycxn-git-of-theseus-0.2.0-dist \
  /nix/store/nsfxna9mgg4ld0508wr9zhanawkril1a-blazingjj-0.8.0 \
  /nix/store/3rd8l1f1bax701526xizfn9jx1gwrp6b-ansible-lint-25.8.2-dist \
  /nix/store/30i8yb157yb61wddkvjbmrsm8za0fmkh-incus-7.6.0-doc \
  /nix/store/dylwq43fs2x8n3zxbfqvhv3zfszqkrq0-python3.14-molecule-26.8.0-dist \
  /nix/store/iyv96i7i84x82cniw0mjg1sl253mmqar-python3.14-mkdocs-include-markdown-plugin-7.3.0 \
  /nix/store/0cbp57xzn4sdgcs7f8fawb7z8x0nqplf-ansible-lint-25.8.2 \
  /nix/store/zddqhcdqmclyss2agk9kcqzp3kjg7pp4-python3.13-pycasbin-2.8.0-dist \
  /nix/store/jk34q1h4zh8qhfq4vddzxnfl9i65a8ff-python3.14-bracex-3.2.1-dist \
  /nix/store/ykfm5z0hp7117wwz9mfhk3iahjz4lysn-python3.13-bracex-3.2.1 \
  /nix/store/8kzs4bly5g8m1156hyprvvf5hqyc7p5j-incus-7.6.0 \
  /nix/store/y9gs5rvy1nivd67jvya25lmqr0z6a5ya-python3.14-molecule-26.8.0 \
  /nix/store/8frlkz4scqpg77nzyx1divgkdg22b0s6-python3.13-bracex-3.2.1-dist \
  /nix/store/l973qbg90fal657j0xdrjm366dls5ypw-python3.14-molecule-26.8.0 \
  /nix/store/8f16d2nqjbn47b290jjmbgkyzmchhwiq-python3.13-sqlalchemy-adapter-1.9.0-dist \
  /nix/store/8r6l594ksl53qjd1v0w4l6jvcj03yxfa-python3.13-molecule-26.8.0-dist \
  /nix/store/9n32iwdh9k3sk8ljp2khsw3x6w50ckvr-annot-0.19.0 \
  /nix/store/w8jzxqavnl2lw8s6lkzswsk1j5d0hdqk-ansible-navigator-26.10.0 \
  /nix/store/id583kvy4nank9wh2zijhi1h77bx2gfn-python3.13-molecule-26.8.0 \
  /nix/store/xn2f32r6y9mwirlhar6c3yj2sjyidyp3-mergiraf-0.20.0 \
  /nix/store/45xdp1dbw6i2j7488q4ln6q6lx55fhx8-incus-lts-7.0.2 \
  /nix/store/8c7afyibz43ccbivfalwd52nrzcrbncg-lazyjj-0.6.1 \
  /nix/store/3rh03pjsf011win6q4rydl16iiwfgfxr-python3.14-pycasbin-2.8.0-dist \
  /nix/store/ykffskx8nhirlz0msc68z289bnrfr4nd-vimplugin-kenjutu-nvim-0.2.4 \
  /nix/store/ps54qp426lmbhl395ji6mfvicdy123kb-python3.13-mkdocs-awesome-nav-3.3.0-dist \
  /nix/store/0zq6hq68p8qk91wzpjq8i46nwy4i93xb-python3.13-mkdocs-include-markdown-plugin-7.3.0-dist \
  /nix/store/474dbqijkkk095hy1j01fm65hfjnp6f2-scap-security-guide-0.1.82 \
  /nix/store/5cv2n1yqmxxcd0byqqavzwfpcz6l53b2-python3.13-wcmatch-10.2.1 \
  /nix/store/zz9xclbimckpfkq58nf6kbnkjybcc6wy-python3.14-bump-my-version-1.7.0-dist \
  /nix/store/0xlz2kr9filmm7x2wygp90ijphm1h8yg-python3.14-pyspelling-2.12.1 \
  /nix/store/y53ij3pl5s86c1vb9mvqvjli9azj663w-python3.14-wcmatch-10.2.1-dist \
  /nix/store/w8m2zshvvd93f5agkii1irgaknydlbg1-jujutsu-0.46.0 \
  /nix/store/2kz6yaqhgc60pl7p19zsg2f26yrr0n7s-jj-fzf-0.38.0 \
  /nix/store/c0vm02spydj0qqi9xnf6mabywv43s5nd-python3.14-sqlalchemy-adapter-1.9.0 \
  /nix/store/2ivfp8n4r9gwzigznwwjki1mndk92j6r-python3.14-bump-my-version-1.7.0 \
  /nix/store/x1pj9x0likk0iq6bw3i0ca1p8jysirls-python3.14-bracex-3.2.1 \
  /nix/store/3rkr7b60kbvjrsfrjf0mfrn4zfkw02rn-python3.13-pyspelling-2.12.1-dist \
  /nix/store/4nf50smslxci784qmcnc86v6iixdf34h-git-of-theseus-0.2.0 \
  /nix/store/dfp1wyqnhpdq04d2bil7klx344sx1b8b-ctags-lsp-0.11.0 \
  /nix/store/n6pbz52lgzl150qnyjqaljs1p1y9g437-python3.14-bump-my-version-1.7.0 \
  /nix/store/ymxsf9dny5frhj23mgx8gwy8qhgxx4rk-python3.14-sqlalchemy-adapter-1.9.0-dist \
  /nix/store/i30w5k4vzvdv1ns4c4aw1rap6sxnqa4c-incus-lts-7.0.2-doc \
  /nix/store/s4f7gn08pj15ap6399hrph1chzvwazan-yatto-1.4.0 \
  /nix/store/wyq650sgg3rdyz81rby519z09a0mc0zr-python3.13-pycasbin-2.8.0 \
  /nix/store/f807mb76yb1spsd03dzk4za4dnz91amg-python3.14-mkdocs-awesome-nav-3.3.0-dist \
  /nix/store/rihrpzk69np3s6jal00kgcbfd05pzlln-python3.13-bump-my-version-1.7.0 \
  /nix/store/432zb7s654f52r5ndc98sz786wwbmx8p-skypilot-0.12.0 \
  /nix/store/k1fjg1r42syq54p8bzqjry3rhn2ff31m-python3.13-sqlalchemy-adapter-1.9.0 \
  /nix/store/41wgsqnzq0jl6qq4m537rwasl0s72x0k-python3.13-bump-my-version-1.7.0-dist \
  /nix/store/qmxfxlx6csswirfliq3g22xyfrv93i9p-jujutsu-0.46.0-doc \
  /nix/store/49fqhm8x1v1b6cp70qnsw54ivfg58rxd-python3.14-wcmatch-10.2.1 \
  /nix/store/pngai2jqqi9wxlvl4lnxyywxf86a0v9m-incus-7.6.0-agent_loader \
  /nix/store/ai0n0mf1aqf0x659a5i3cq0kcvvarf51-python3.14-pyspelling-2.12.1-dist \
  /nix/store/jdyxschnlvn3j7i3kzci59ypg3l8pqmh-skypilot-0.12.0-dist \
  /nix/store/kz98b6xf87r4say021k665hkz3haih1q-python3.14-mkdocs-awesome-nav-3.3.0 \
  /nix/store/72wx84zpmc5ixzw8gsgmn4a8dk51xiv3-ansible-navigator-26.10.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a93c9bff6y5pgnz9wfmxgf95bb13j9zi-python3.14-mkdocs-include-markdown-plugin-7.3.0 \
  /nix/store/gaxb9lz3llshflf9gqdnb8rk4z724y5w-python3.14-pyspelling-2.12.1 \
  /nix/store/vg2din77q8j7k4jpljzicays3w8387qi-python3.13-bracex-3.2.1-dist \
  /nix/store/dlmibmyzhzwcrs4lfs2w1s390amsc26i-python3.13-wcmatch-10.2.1 \
  /nix/store/7m8ibn93rjddgk6p72nfhmyc8a44r2gx-python3.14-mkdocs-awesome-nav-3.3.0 \
  /nix/store/kp9p8i1rrn60023bhr6y3w0jbxm5w8d6-python3.14-bump-my-version-1.7.0 \
  /nix/store/8zzvb7fwdc0cf3chfjyr95i6699xglaa-python3.13-mkdocs-awesome-nav-3.3.0-dist \
  /nix/store/lvb1zmy25xwlq9cn07wlig5n3w0bzsgc-python3.14-bracex-3.2.1-dist \
  /nix/store/sh092c64wi8v6cmp4wywqg4icgjhmrni-incus-lts-7.0.2 \
  /nix/store/nzz03g8z75y04zcp9r53sx2r9q1qc9gw-python3.14-bump-my-version-1.7.0-dist \
  /nix/store/1dvzcnihb86acyc24bxh70jc4dzslirg-jujutsu-0.46.0-doc \
  /nix/store/x9r6gwd5lhkc5lc29s0q8046kj7v302c-jujutsu-0.46.0 \
  /nix/store/g7bkma3gcfh5b3l8464hj18iigp2kgsf-skypilot-0.12.0-dist \
  /nix/store/1pj97rpxn7sw9vqv84zipy4ykmppb10c-python3.14-mkdocs-include-markdown-plugin-7.3.0-dist \
  /nix/store/gh79x15y47qsqwvx72h3h1s3b704gpwa-python3.13-pycasbin-2.8.0 \
  /nix/store/ysnrscyif8kjfpxvskhgja4hpqzjql7x-python3.13-pycasbin-2.8.0-dist \
  /nix/store/96mhnggdhbnkiklqz823wsxmhag8yrdz-python3.13-mkdocs-include-markdown-plugin-7.3.0-dist \
  /nix/store/yz9g8hzakr7q6805mk903w0yavcl2vhw-python3.13-molecule-26.8.0-dist \
  /nix/store/7g5v70kp0wn6iz2vxxq7fkh49qs3wjyi-python3.14-molecule-26.8.0 \
  /nix/store/7p6w39kngaw87g5c2lh64si9m5lgcwd7-annot-0.19.0 \
  /nix/store/dfyrdzvdmh8k2damfh571y2lzzhdh7ah-vimplugin-kenjutu-nvim-0.2.4 \
  /nix/store/8qp7i8iya5im562frnfd978s9piyk31v-ctags-lsp-0.11.0 \
  /nix/store/f1hxr9g7m6cpp3wgahw1hy4lj215k72q-python3.13-bump-my-version-1.7.0 \
  /nix/store/p2lcp3nj79ysj81nb2yxflm33ly180c7-git-of-theseus-0.2.0-dist \
  /nix/store/2rrz5s753d1h521y52q3jgqs2bk88ccj-python3.13-mkdocs-awesome-nav-3.3.0 \
  /nix/store/y9xfzgdldyjga9v7jarf84a7fiymmffx-ansible-navigator-26.10.0-dist \
  /nix/store/2s2zvpcmyb4khc6finqbcgnqk9bda2f0-python3.13-bump-my-version-1.7.0-dist \
  /nix/store/vsv24i6m302xjv617srsc3fml5hw2128-python3.14-molecule-26.8.0-dist \
  /nix/store/62c8wgsab17aawlgzlx5qyhffhahnl0r-incus-7.6.0-doc \
  /nix/store/69hd7b24rm1aq212mh34a81wi2f64nyx-incus-7.6.0-agent_loader \
  /nix/store/3aa2nnl24yq5yzn7iq7s6chlg0n4v2xp-python3.13-molecule-26.8.0 \
  /nix/store/xhzxvb8v2li78ihmdgh9r7wqxq3p14vs-ansible-lint-25.8.2-dist \
  /nix/store/7mpx63aa25lldzzq95j4qwnq8pwl1y3z-blazingjj-0.8.0 \
  /nix/store/2qzajvyl4sd7sdagkmvwh6ccy1f0dpnh-incus-lts-7.0.2-doc \
  /nix/store/6k3a9ns5l4jbhmakhq04bfmbjd7k0jwg-incus-lts-7.0.2-agent_loader \
  /nix/store/dcqgcd0ifxsyd49wy5lpw6bcj65zd53r-python3.14-wcmatch-10.2.1 \
  /nix/store/aa18h3h1zn0ls8b5b4wxq93y7c66jbzd-python3.14-sqlalchemy-adapter-1.9.0-dist \
  /nix/store/l4v7pzkqn55gw00lcxhvh31hfqh4l244-python3.13-bracex-3.2.1 \
  /nix/store/12if5d1wxdb9ipdij5ghacdzgbvjxx92-ansible-lint-25.8.2 \
  /nix/store/64935i7ixg91i999j378qbgyijr1n7g4-python3.14-pyspelling-2.12.1-dist \
  /nix/store/dl2hw0fp06kjq9yx2h04ys0d6qy7sfci-python3.14-bump-my-version-1.7.0 \
  /nix/store/1x941vfaii8dpnqbnfqzx9bws40zgm9f-python3.14-pycasbin-2.8.0-dist \
  /nix/store/hqc7d85k378br3xm9342n0c4hm9g4r4c-python3.13-mkdocs-include-markdown-plugin-7.3.0 \
  /nix/store/xk0wx8vaayid74vzl45811hq4jagiyc4-python3.13-pyspelling-2.12.1 \
  /nix/store/31gps6pj2n9rga20k43awbmlzqp6b628-scap-security-guide-0.1.82 \
  /nix/store/0al6mqc1dyzwn7g4m8ds4bmm03232vg4-python3.14-wcmatch-10.2.1-dist \
  /nix/store/c7y47iy8zjzns3fraja02z14f930kslm-python3.14-sqlalchemy-adapter-1.9.0 \
  /nix/store/4syf1yh7mn0y3w6n61jxfx8rhr9s45wc-python3.14-pycasbin-2.8.0 \
  /nix/store/2c0hfgdsbgp2bvjy83yqlib82c4pf2cz-skypilot-0.12.0 \
  /nix/store/asj6qmfflxymywrjkwblikgs498ss1nf-python3.14-bump-my-version-1.7.0-dist \
  /nix/store/qsfj2k1nw9bvrn7c5pr9gsf8r07jm6p4-python3.14-bracex-3.2.1 \
  /nix/store/g8d48rm8ilxc7kmiyb6gv6rhnd54216f-jj-fzf-0.38.0 \
  /nix/store/vw6p7js8bnv2zymjs5a4av7z4asr51pq-yatto-1.4.0 \
  /nix/store/5n01csijgzs9v3wznp5qaw71iy2qrbrm-python3.14-molecule-26.8.0 \
  /nix/store/7a0vz133qgyqmrdwwzfbi57p0s33dlcl-ansible-navigator-26.10.0 \
  /nix/store/9pvy7kl30vldx3zadb7m3wr5r10nax43-python3.13-sqlalchemy-adapter-1.9.0-dist \
  /nix/store/34zs8f4nwk1j1jmspgq2bm39lskvl918-python3.14-mkdocs-awesome-nav-3.3.0-dist \
  /nix/store/7r07mrd528m6sw28spp4iknqifpsm9r1-jj-vine-0.5.4 \
  /nix/store/1ncy32lpwhi4ybsz2j13zdys1wwd6h02-mergiraf-0.20.0 \
  /nix/store/czb2r5ijlm2zsy8khc8skcim75pbw2cv-python3.14-molecule-26.8.0-dist \
  /nix/store/kflrjxh7wlszv8lf408sd146697h82an-git-of-theseus-0.2.0 \
  /nix/store/hvgkbr8axpnasi129rx7p7m0ppzgl2kq-python3.13-pyspelling-2.12.1-dist \
  /nix/store/7172dkmm560sjbkkvhgbcmcxzfah0x42-python3.13-wcmatch-10.2.1-dist \
  /nix/store/b8sxmp28s29g8rsp07g7i0rzbnq0mklx-lazyjj-0.6.1 \
  /nix/store/fd6kpz8ff0j667mdxnymcm0zfvrgs4m6-python3.13-sqlalchemy-adapter-1.9.0 \
  /nix/store/rvn25g7szk3s0xb7mndxc4xbrqf2bzmg-incus-7.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ps71xy7p3lljy6mizb7ls4gnqqy6vq0x-python3.14-molecule-26.8.0 \
  /nix/store/wq53l3sj9vl0g3i7sckpmbhbs26qnh8f-python3.14-pyspelling-2.12.1 \
  /nix/store/pj180ld2w0phl2m9lawpb240z2hg7jmh-python3.14-sqlalchemy-adapter-1.9.0-dist \
  /nix/store/ldkk7wny9gcnn14wpik43ny08ia6jlwp-python3.14-bracex-3.2.1 \
  /nix/store/xs5qyy5i0krdypkcjvrpjyny0g92rclf-python3.13-pyspelling-2.12.1-dist \
  /nix/store/xs9n8hzghi5c4b2v4di4zfjqqp5dq9i9-python3.13-wcmatch-10.2.1-dist \
  /nix/store/9q680qbqrzzz33kvmmzlwycxmkl8lz7s-python3.13-bump-my-version-1.7.0-dist \
  /nix/store/jnfxzd7qpzl4j8xnjzjw78k3nmkjp22j-python3.13-bracex-3.2.1-dist \
  /nix/store/15hbw16mp5pddgas1iphb0i95q23lpxk-vimplugin-kenjutu-nvim-0.2.4 \
  /nix/store/4y544ddx0zw4knjbawsm8fiq7wshp9ix-lazyjj-0.6.1 \
  /nix/store/08f3qjycc3i9ky9z97qx74my1zp22if2-git-of-theseus-0.2.0 \
  /nix/store/js05ky4m41a1x9dajc8m2mvc981mxs2k-python3.13-bracex-3.2.1 \
  /nix/store/554056gz9fr1sq0k00nyi76y7k353mvl-yatto-1.4.0 \
  /nix/store/37c3vqp8n3rl79kzbjr30xg80hkqd45j-ansible-lint-25.8.2 \
  /nix/store/34nmh2748myayi0rrmla3k39l56a17hj-python3.13-sqlalchemy-adapter-1.9.0-dist \
  /nix/store/kw9376m4qq4j8sw43x2z7pr0r9lfmaih-python3.14-molecule-26.8.0-dist \
  /nix/store/mfdv0sizq637zc0ggkw3l8lrrd63h52r-jujutsu-0.46.0 \
  /nix/store/idiibnph9v7r07x7c8jaqccjd171zp0j-jj-fzf-0.38.0 \
  /nix/store/9lmhq3i93sz8iniqbhjkkxcc0pwm4r1c-python3.14-molecule-26.8.0-dist \
  /nix/store/96151dk5brxv3sgv2aimyrll5cx6hnhf-python3.13-pycasbin-2.8.0-dist \
  /nix/store/w8qxjxnlqv29ayadwd4nm1avrmzjjsyp-python3.14-bump-my-version-1.7.0 \
  /nix/store/yinz806ipdjqks7l5jvzw94nj78m8n29-python3.13-molecule-26.8.0-dist \
  /nix/store/yl4ldxq1798v73cz5xabz7b47jiknnjb-python3.14-pycasbin-2.8.0-dist \
  /nix/store/x3fvqzz4zxsv8j8w52a6viqhmnrss6fi-python3.13-pycasbin-2.8.0 \
  /nix/store/57i2vhhp7afpmy20hw8yafivjf6gqwzw-python3.14-bracex-3.2.1-dist \
  /nix/store/00fvlqarlah03431bc3bxh8rxl7krvid-ansible-navigator-26.10.0 \
  /nix/store/i405i59nmpbpjg3m28m2ypnv61qiy4bm-blazingjj-0.8.0 \
  /nix/store/5a2s904xs5s36igdadafflziwhv9mryk-python3.14-mkdocs-include-markdown-plugin-7.3.0 \
  /nix/store/r691lxfyb4ik3540wx8bpk9xm7v3g007-python3.13-mkdocs-awesome-nav-3.3.0-dist \
  /nix/store/6j6csi1ckgywzrkip2j8n35kcfy6a4bg-ctags-lsp-0.11.0 \
  /nix/store/hwjpishk6b3gxyqxxx6mdyg64h8hbfdj-python3.14-molecule-26.8.0 \
  /nix/store/b24a6bkz0kxxs8gj3ff24wf2ymbzqayk-git-of-theseus-0.2.0-dist \
  /nix/store/lk2xpwxsslivvr7hx0jg39fn8izka1i6-python3.14-sqlalchemy-adapter-1.9.0 \
  /nix/store/pg56d2r4g7w4p48zcf5y5k4l7zlq8mi2-python3.13-bump-my-version-1.7.0 \
  /nix/store/655hv8sykcx884372vqfjylfn3cmqxrn-python3.13-mkdocs-awesome-nav-3.3.0 \
  /nix/store/50bla74r7dbpf95c8f2fyrkzmbm4j9qn-annot-0.19.0 \
  /nix/store/qalajq3b8wvc26057kcwnk1vml5v0d2w-python3.14-wcmatch-10.2.1 \
  /nix/store/j74ky6kci36l5fdxm3lghpwqdld19yzb-python3.13-mkdocs-include-markdown-plugin-7.3.0-dist \
  /nix/store/5r28wmmmk1vnr8ksg5jyzx2vh9kq392y-python3.13-molecule-26.8.0 \
  /nix/store/bcay2crgyasphx2a60yz9xy1mf07lnyw-python3.14-mkdocs-awesome-nav-3.3.0 \
  /nix/store/z66gashizcq3p2qdjmj3vqlis19x3563-python3.13-sqlalchemy-adapter-1.9.0 \
  /nix/store/20l6zbrfhsqlhk18g3gx06fh8aqgsybm-python3.13-pyspelling-2.12.1 \
  /nix/store/waam7pmxs7k4c8fcrqvxjadkkj5rkcwd-skypilot-0.12.0-dist \
  /nix/store/7vq6bm0i7i6c53923g22ajaygxv0nnvp-python3.14-mkdocs-awesome-nav-3.3.0-dist \
  /nix/store/ri4dzivmlycibf5br6qyxghriznnbylv-python3.13-mkdocs-include-markdown-plugin-7.3.0 \
  /nix/store/2w9wi548d7wdwjxws1jvi5q8hx7r5gcy-python3.14-pycasbin-2.8.0 \
  /nix/store/dp492p0cfl9ym5ly9sbd1nx3db2zhjzm-skypilot-0.12.0 \
  /nix/store/2b585h8qi95kp8pb2mv6zckzc3bgr6h4-mergiraf-0.20.0 \
  /nix/store/nhxd7ih0lf6rw14ri3254zz3l67w9s75-jujutsu-0.46.0-doc \
  /nix/store/7xsw7pii8sc5d0k18bjhvbysxlyz7v92-python3.14-pyspelling-2.12.1-dist \
  /nix/store/yyvy16phyddx6i8xc210kxwwpwbx90d2-ansible-lint-25.8.2-dist \
  /nix/store/5irkajsdvpdh43qcp3krzhiigv59hw0f-jj-vine-0.5.4 \
  /nix/store/bhcgj52h0hmchlpgpgg0jjdbcd4xkk00-python3.13-wcmatch-10.2.1 \
  /nix/store/b1mfdmlvvrw04csa32rn8ij8pag3ikvs-python3.14-bump-my-version-1.7.0-dist \
  /nix/store/3bw1q6ic52jbys91i86ivpdq7q0b5j92-python3.14-wcmatch-10.2.1-dist \
  /nix/store/vlh6gpv4zfly3cr6ac2bm3yqjs46lwpf-python3.14-bump-my-version-1.7.0 \
  /nix/store/hgridkmdcgv42zdmybw6l3n21qrps06h-python3.14-mkdocs-include-markdown-plugin-7.3.0-dist \
  /nix/store/r0xqld9six0d2gx1wmvdlymha0sysgwb-ansible-navigator-26.10.0-dist \
  /nix/store/izrd5c33jawz2zb16iz9yynbxq783dfr-python3.14-bump-my-version-1.7.0-dist
```
---
### `x86_64-linux`

  :x: 15 packages failed to build:

- python313Packages.e2b
- python313Packages.e2b-code-interpreter
- python313Packages.semgrep
- python313Packages.libsast
- python314Packages.e2b
- python314Packages.e2b-code-interpreter
- python314Packages.libsast
- python313Packages.whispers
- python314Packages.whispers
- route-detect
- python314Packages.semgrep
- semgrep
- swaggerhole
- whispers
- mobsf

  :white_check_mark: 37 packages built:

- ansible-lint
- ansible-navigator
- bump-my-version
- ctags-lsp
- blazingjj
- incus
- incus-lts
- jj-fzf
- jj-vine
- jujutsu
- lazyjj
- mergiraf
- git-of-theseus
- molecule
- python313Packages.bracex
- annot
- python313Packages.bump-my-version
- python313Packages.mkdocs-awesome-nav
- python313Packages.mkdocs-include-markdown-plugin
- python313Packages.molecule
- python313Packages.pycasbin
- python313Packages.pyspelling
- python313Packages.sqlalchemy-adapter
- python313Packages.wcmatch
- python314Packages.bracex
- python314Packages.bump-my-version
- python314Packages.mkdocs-awesome-nav
- python314Packages.mkdocs-include-markdown-plugin
- python314Packages.pycasbin
- python314Packages.pyspelling
- python314Packages.molecule
- python314Packages.sqlalchemy-adapter
- python314Packages.wcmatch
- skypilot
- scap-security-guide
- yatto
- vimPlugins.kenjutu-nvim

---
### `aarch64-linux`

  :x: 15 packages failed to build:

- python313Packages.e2b-code-interpreter
- python313Packages.e2b
- python313Packages.semgrep
- python313Packages.libsast
- python314Packages.e2b
- python314Packages.e2b-code-interpreter
- python313Packages.whispers
- python314Packages.libsast
- python314Packages.semgrep
- route-detect
- python314Packages.whispers
- semgrep
- swaggerhole
- whispers
- mobsf

  :white_check_mark: 37 packages built:

- ansible-lint
- ansible-navigator
- bump-my-version
- ctags-lsp
- blazingjj
- git-of-theseus
- incus-lts
- jj-fzf
- incus
- jujutsu
- lazyjj
- jj-vine
- mergiraf
- molecule
- python313Packages.bracex
- annot
- python313Packages.bump-my-version
- python313Packages.mkdocs-awesome-nav
- python313Packages.mkdocs-include-markdown-plugin
- python313Packages.molecule
- python313Packages.pycasbin
- python313Packages.pyspelling
- python313Packages.sqlalchemy-adapter
- python313Packages.wcmatch
- python314Packages.bracex
- python314Packages.bump-my-version
- python314Packages.mkdocs-awesome-nav
- python314Packages.mkdocs-include-markdown-plugin
- python314Packages.molecule
- python314Packages.pycasbin
- python314Packages.pyspelling
- python314Packages.sqlalchemy-adapter
- python314Packages.wcmatch
- skypilot
- vimPlugins.kenjutu-nvim
- yatto
- scap-security-guide

---
### `aarch64-darwin` (sandbox = true)

  :x: 14 packages failed to build:

- python313Packages.e2b
- python313Packages.e2b-code-interpreter
- python313Packages.libsast
- python313Packages.semgrep
- python313Packages.whispers
- python314Packages.e2b
- python314Packages.e2b-code-interpreter
- python314Packages.libsast
- python314Packages.semgrep
- python314Packages.whispers
- route-detect
- semgrep
- swaggerhole
- whispers

  :white_check_mark: 34 packages built:

- annot
- ansible-lint
- ansible-navigator
- blazingjj
- bump-my-version
- ctags-lsp
- git-of-theseus
- jj-fzf
- jj-vine
- jujutsu
- lazyjj
- mergiraf
- molecule
- python313Packages.bracex
- python313Packages.bump-my-version
- python313Packages.mkdocs-awesome-nav
- python313Packages.mkdocs-include-markdown-plugin
- python313Packages.molecule
- python313Packages.pycasbin
- python313Packages.pyspelling
- python313Packages.sqlalchemy-adapter
- python313Packages.wcmatch
- python314Packages.bracex
- python314Packages.bump-my-version
- python314Packages.mkdocs-awesome-nav
- python314Packages.mkdocs-include-markdown-plugin
- python314Packages.molecule
- python314Packages.pycasbin
- python314Packages.pyspelling
- python314Packages.sqlalchemy-adapter
- python314Packages.wcmatch
- skypilot
- vimPlugins.kenjutu-nvim
- yatto
