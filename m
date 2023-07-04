From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs manual has an insane number of dependencies
Date: Tue, 04 Jul 2023 13:12:06 +0000
Message-ID: <63513.c1620228350@nixpkgs.nixlore.dev>
In-Reply-To: <63513@nixpkgs.nixlore.dev>
References: <63513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63513#issuecomment-1620228350
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get just 155 on c6fb584988ff69223a77961036ff2a4a83fedad2:

Details
```
these 155 derivations will be built:
  /nix/store/bzq60ip2z5xgi7jk6jgdw8cngfiwjrcm-bootstrap-tools.tar.xz.drv
  /nix/store/ks6kir3vky8mb8zqpfhchwasn0rv1ix6-bootstrap-tools.drv
  /nix/store/cxa72cgc4lh6rcs3fhd4rp8v4cir0yi1-bootstrap-stage0-stdenv-linux.drv
  /nix/store/yfk7pxs5xjr40a8pal40n8wd5llcd267-bootstrap-stage0-glibc-bootstrapFiles.drv
  /nix/store/72rqgn44l2cmcvjqyvf02rf43dhwgs6d-bootstrap-stage0-binutils-wrapper-.drv
  /nix/store/96vfkmvdzm0z57yagslb5dxn21j6arzg-bootstrap-stage1-gcc-wrapper-.drv
  /nix/store/wqfxg0cph4p4wxpyimi60pnlqfwxg85z-config.sub?id=63acb96f92473ceb5e21d873d7c0aee266b3d6d3.drv
  /nix/store/yss6aaajly386564swgpbnikqs8fnpdh-config.guess?id=63acb96f92473ceb5e21d873d7c0aee266b3d6d3.drv
  /nix/store/qn82nxlgqx8kc6ck2pi2sjvw1awy0c4c-gnu-config-2023-01-21.drv
  /nix/store/qv2khpmq01awmmw34frsy9xgcw35hkzm-update-autotools-gnu-config-scripts-hook.drv
  /nix/store/r3gh4p2kcsj6zlix1fzy88dssn7vyraf-bootstrap-stage1-stdenv-linux.drv
  /nix/store/df0g1zrba8a4kdx7w4g2n1hjnbxqz5hf-gnum4-1.4.19.drv
  /nix/store/ir775slmxy1zj9bfyls527g69dxkm1mf-zlib-1.2.13.drv
  /nix/store/jh05ww43r4jfnh9hr38cbr6v8g2wqh9q-perl-5.36.0.drv
  /nix/store/4md1rkrg0iv8gyc2x40mbww60954xjcy-bison-3.8.2.drv
  /nix/store/15dkggyisaf8749ydhg4n5h9al4yn12q-gnu-config-2023-01-21.drv
  /nix/store/im0iwv13mj0lvy8351jcmn744f9vcckw-bootstrap-stage1-stdenv-linux.drv
  /nix/store/bbrb2z077czmig7h0pqdhvn57va7xcch-update-autotools-gnu-config-scripts-hook.drv
  /nix/store/k7f6ijhv82rway3dygq4qiaf5bcfgm0l-expand-response-params.drv
  /nix/store/wnpncmi4igkndxfpfb3n0l5f2aih0nw6-bootstrap-stage-xgcc-gcc-wrapper-.drv
  /nix/store/7g32bhz3kc31a7gb95mgi5dzl3nd6073-bootstrap-stage-xgcc-stdenv-linux.drv
  /nix/store/2c90gp52cvdprpj314d86qii9qil4fkb-gettext-0.21.1.tar.gz.drv
  /nix/store/vixjn62jfklam7hfnx7w1wb1p5kwpbvn-xz-5.4.3.tar.bz2.drv
  /nix/store/2yygphwc8zq0v3m12863d2mh9w3vas2r-xz-5.4.3.drv
  /nix/store/y6ndg6m0z0fmjmqn2lsdfxk4mngvds16-bash-5.2-p15.drv
  /nix/store/fr4n7y9kz172gbb0xb1jjj6phf3466ja-gettext-0.21.1.drv
  /nix/store/0d96cwqrkr3xn7hj8famlr2f166gyrgf-binutils-2.40.drv
  /nix/store/jq4vghlkw2xs5sn2y05k8spvmbyx4va3-bootstrap-stage-xgcc-stdenv-linux.drv
  /nix/store/yyh0i327fgmfnbz9gdylibcgj1gwgxzv-expand-response-params.drv
  /nix/store/0fg08dny84mld8fyghiyslix7gim9l14-binutils-wrapper-2.40.drv
  /nix/store/2cr501rrskbcv038h11sj03vv4spn4q3-patchelf-0.15.0.drv
  /nix/store/fd7x6bw5gp22rbin304hg75h6ik84j93-texinfo-7.0.3.tar.xz.drv
  /nix/store/9b8p5ry2c4yxfdc125rrdx4ksy02qkqc-texinfo-7.0.3.drv
  /nix/store/9jvdcdwk0a6p1nanr39iw81gzdz6gjr6-bash-5.2-p15.drv
  /nix/store/ggcm5z5233z91a89smwqhag7wgqaky4s-nuke-references.drv
  /nix/store/qhsdzd17a85cgd7mhy531f0v6k4v7rbi-gmp-6.2.1.drv
  /nix/store/i61gi2x8jzg8wx25v7razb5lx8gg2awb-mpfr-4.2.0.drv
  /nix/store/gyqj5mlzy2298faj4mb6nypspx323861-libmpc-1.3.1.drv
  /nix/store/knw79skc43zxifh0f3kgsi76ij2y8cbs-which-2.21.drv
  /nix/store/mh5kai9lgn2n3g16fhn84z315qh6ihnz-gcc-12.3.0.tar.xz.drv
  /nix/store/wz2sj7m8n5brkysxjk2c6y66mz0hgdg6-isl-0.20.drv
  /nix/store/5r36xr1x12h5ba2dg1xl0rgsvqjhg3wd-libxcrypt-4.4.35.tar.xz.drv
  /nix/store/xgyjar0w1f633dpkzsrds4idpb4h9wv6-libxcrypt-4.4.35.drv
  /nix/store/8km1b8jw1jmrdrkg40hg4wl2nhrsfjwh-xgcc-12.3.0.drv
  /nix/store/fvjis3z954kqc6hx12ylb2fjfqh1yzxy-bootstrap-stage2-gcc-wrapper-12.3.0.drv
  /nix/store/ijkvm6pmhvbxjyb6jdg9if7ymp1npp4k-gnu-config-2023-01-21.drv
  /nix/store/k1r76nfhbqxk959mwm97pnn8wq5abka0-update-autotools-gnu-config-scripts-hook.drv
  /nix/store/hwkf6qdsla3pf2sggqiwb1qsjqnb8w54-bootstrap-stage2-stdenv-linux.drv
  /nix/store/30c5wsyi0k218pfp01dgfxj2jb2v7kfq-patchelf-0.15.0.drv
  /nix/store/5vdxkph1821vyrd7q9rcvsy8i0yjzc2y-expand-response-params.drv
  /nix/store/7ia6k1dmwq1m89r3z9l6qlp9mmy2ml5z-bootstrap-stage2-stdenv-linux.drv
  /nix/store/h474jlc4r9hbdk5s6q8rd36yzhk7lgfw-binutils-patchelfed-ld-2.40.drv
  /nix/store/kpf39c8342mwwrjiwa4qgrq2xa0h3bav-binutils-patchelfed-ld-wrapper-2.40.drv
  /nix/store/0y2nv0r1hq3gplk7m9y84a56i4znpk8j-bootstrap-stage3-gcc-wrapper-12.3.0.drv
  /nix/store/9igl6ckkd7w5jlx1zjwz28b5frw2kfnp-gnu-config-2023-01-21.drv
  /nix/store/ry8nahrcjr051047xq928q8q5dn1c8m0-update-autotools-gnu-config-scripts-hook.drv
  /nix/store/4qqfls7smzp8wy9bqcxwwb0vkqyfkhjg-bootstrap-stage3-stdenv-linux.drv
  /nix/store/7bfgvxih9xhmxx9mnyid0b8iic79y5kf-nuke-references.drv
  /nix/store/ik1va0m6ck2yg5i86inm6588lxw7v8zp-bootstrap-stage3-stdenv-linux.drv
  /nix/store/z8j4nwgqxqbx4dbxjddpmk9ldfhhcl2r-gmp-6.2.1.drv
  /nix/store/880vh7radz43m7q2dlf58bq9izi08jk3-mpfr-4.2.0.drv
  /nix/store/dfrh0jmh9yy4wmndqwvl629j7771zaig-bash-5.2-p15.drv
  /nix/store/nqajkg40zll8074658rfsywz0kvilmlj-xz-5.4.3.drv
  /nix/store/dzdax5p1m04hcvy3f373cpsm44ddygcb-texinfo-7.0.3.drv
  /nix/store/gnrqaaza6cpnl9lyfyyrqjhhzdla6b4x-libxcrypt-4.4.35.drv
  /nix/store/2pachhrg9gjs73nvkj3495f6jkprk2p3-gcc-12.3.0.drv
  /nix/store/8rhg526y7w8nr83m71zlkm82970xbkj3-bootstrap-stage4-gcc-wrapper-12.3.0.drv
  /nix/store/rc3fzmj4gk1iabpjfz2w3hrkjqf1bwf6-gnu-config-2023-01-21.drv
  /nix/store/n36qa6fqk1ljsrai822j0rk266h2shjf-update-autotools-gnu-config-scripts-hook.drv
  /nix/store/0sdr16llhnj3n1k2sgx7207shzmpz1v8-bootstrap-stage4-stdenv-linux.drv
  /nix/store/29yjg4ilzpdwh4m45lv6c4m5v2lppsn2-bash-5.2-p15.drv
  /nix/store/05fiva4p8y6svbf41kdvrzncnzy9ycd1-expand-response-params.drv
  /nix/store/0g8vkw9b4kf49qa60fxdfcv9s3gf8355-pip-install-hook.drv
  /nix/store/4ib7jb3q0xssb2l1rqwa7vlg0lz7blmf-wrap-python-hook.drv
  /nix/store/74n5fm5ffakw7mz16mjhdfirxkjjvmvd-python-remove-bin-bytecode-hook.drv
  /nix/store/932vrsxgwm6g3763j3rfinc1px3zv89k-setuptools-67.4.0-sdist.tar.gz.drv
  /nix/store/gbzd3kpw8mp6s318pml6xana91hrasfw-setuptools-setup-hook.drv
  /nix/store/dfvcm13d0gyxdabyfhy8lwn22fj1v885-python3.10-bootstrapped-pip-23.0.1.drv
  /nix/store/jb4k1vfpda09sznrqddadm5w5kqxfbpf-python-namespaces-hook.sh.drv
  /nix/store/9aqz9k210jlshw9kwqr521b9gpji6fl5-ensure-newer-sources-hook.sh.drv
  /nix/store/pdq3dzy9mv4a53lfnzdk9ch0cbfgv6pk-ensure-newer-sources-hook.drv
  /nix/store/pvmzsrjz5pams7rrnfa589dlw3a01mal-python-remove-tests-dir-hook.drv
  /nix/store/sa6cl8bapfsy36ky33h8819h0lxlf0fm-python-imports-check-hook.sh.drv
  /nix/store/2f65yahkqqzzlsxmhrnin3kkp3wpjrdi-python3.10-setuptools-67.4.0.drv
  /nix/store/7vjcz2ca43ckp1hjrvc361dvdmxhmb3z-python-catch-conflicts-hook.drv
  /nix/store/m3x28yxz5isvq3x1az8f2wpk8drvn13a-python3.10-wheel-0.38.4.drv
  /nix/store/0q9fjmd33mwi2gwg4xc5pqys2yax55h1-setuptools-setup-hook.drv
  /nix/store/0v9rhmwyy2nljgl48rd1sc1dzw85jq8p-git-2.41.0.tar.xz.drv
  /nix/store/5yzp580n67ikaz10fylp82x97z8g8rni-cargo-check-hook.sh.drv
  /nix/store/gq69b4678qsswsqhfs3yzxla1qfxp1m9-cargo-setup-hook.sh.drv
  /nix/store/p8kvzdm0jxp995s7605icwfhxlb21lsl-source.drv
  /nix/store/4jpgpfa569jsbjcmy06kqbk3h8p0w1l2-wrap-python-hook.drv
  /nix/store/99qw675lzdiy5bjgwnn885k0w3a9sghv-cargo-vendor-normalise.drv
  /nix/store/pqzz7q31qn0x004xg1viz36crx6xab9i-git-minimal-2.41.0.drv
  /nix/store/qi5hdmbb985sxhyzlbhps9jg65v10p8j-nixdoc-2.3.0-vendor.tar.gz.drv
  /nix/store/vmkhqrbba05vvz8gr5sc93yggkhrd0fk-cargo-install-hook.sh.drv
  /nix/store/zpi7glnyk7dwcbjwrnf970xh5466lwi8-cargo-build-hook.sh.drv
  /nix/store/c5b4jjc9r0zrsap97mic9m8da0rrisd7-binutils-wrapper-2.40.drv
  /nix/store/99znpmsdx215iyjib6df89wzb6b2qf7f-python-catch-conflicts-hook.drv
  /nix/store/rv36grrm6db62mw3ldbbfgac1vsqncnk-python-imports-check-hook.sh.drv
  /nix/store/6b73zs3dj08yh7hg039k8lrzld2s3871-setuptools-67.4.0-sdist.tar.gz.drv
  /nix/store/xrfj6fsyh7d0bdqjcr47wblignyli5iq-setuptools-setup-hook.drv
  /nix/store/zclqzasj6rb77i0z2xpiychym4q5fb1d-pip-install-hook.drv
  /nix/store/vg5dwiynqihlvk3rpb33q2yzjz08yyz3-python3.10-bootstrapped-pip-23.0.1.drv
  /nix/store/frl8wrr6ypwa46yndawvly0g09j732dq-python3.10-wheel-0.38.4.drv
  /nix/store/fh93kpwijp9zrf26l98ga7nlhrhg5b6z-setuptools-setup-hook.drv
  /nix/store/xcs8a61gw360agfxy1sl57cz6sw8gygg-python3.10-pip-23.0.1.drv
  /nix/store/jvkzjqhnf0znb335wkj7icyhff3fg475-pip-install-hook.drv
  /nix/store/zcdwz85bmgi8n0qlr6px1wf5k2pvhri8-setuptools-check-hook.drv
  /nix/store/zijsg5qqsavn19wd5gdnirdldkl6z82j-python-output-dist-hook.drv
  /nix/store/c2hyrv09v59fbyr327zghkpzjssdy83n-python3.10-pyelftools-0.29.drv
  /nix/store/m4flmmfl0vd1y9m3w6v8lv0y74g9c51q-python3-3.10.12-env.drv
  /nix/store/fnqw1svvjn8j6mr1k9j3q8gdhmihv5jz-auto-patchelf-hook.drv
  /nix/store/hvx464rx6b994hld001brs0yaifvh4db-rust-1.69.0-x86_64-unknown-linux-gnu.tar.gz.drv
  /nix/store/6l15z9bjm1yfs919hb0adsi1b3xmr1j1-rustc-bootstrap-1.69.0.drv
  /nix/store/9g35d21ngxj3qc4r17kv7p0lwfvj91l1-rustc-1.70.0-src.tar.gz.drv
  /nix/store/3bvzh11b7rjx5wca4syz5rnnplmvw55c-cargo-bootstrap-1.69.0.drv
  /nix/store/amhqyz0b2c8wq127az5p9a2kpby36v0w-cargo-build-hook.sh.drv
  /nix/store/xd26x0vr85n7zcvm6vx6iq0y2mz90x9n-cargo-check-hook.sh.drv
  /nix/store/pg989bi5ikagnw93aj39giksrm2q5pg6-cargo-1.70.0.drv
  /nix/store/37y6y61hbsil6pdq6zpp0vv8v657dd9q-cargo-check-hook.sh.drv
  /nix/store/syp0bjixir0vmyf114z5ji5lyszvzwsg-cargo-build-hook.sh.drv
  /nix/store/pbssqm20cklj6i8r0d3rjry6jsc4mbx4-cargo-auditable-0.6.1.drv
  /nix/store/5ghb1z8xk063pv8aqgxwgafmdkf7d3gi-auditable-cargo-1.70.0.drv
  /nix/store/2avzqf5qy8l792qz35cs84p0xmji7avj-cargo-auditable-0.6.1.drv
  /nix/store/zzax3dvxcll8aq0qw23phjxlim727hhi-auditable-cargo-1.70.0.drv
  /nix/store/1cv5park0hd767mcpsfbxxsl82ff566x-nixdoc-2.3.0.drv
  /nix/store/2khac342z9xck59vflzzd7y88slpf66b-python3.10-pip-23.0.1.drv
  /nix/store/fqcc3zlsfpp890w9h13cjcmxdz43gim7-pip-install-hook.drv
  /nix/store/xhn5dc858c4fhc5173yk8nsim3p60iky-pip-build-hook.sh.drv
  /nix/store/fz50w2xjf91a6v0raxndfyl20gci5df8-python3.10-flit-core-3.8.0.drv
  /nix/store/1hq03cj3v1klbdg0gh66hpadmc1ah43b-python3.10-typing-extensions-4.5.0.drv
  /nix/store/2pj9j1776j6g4zb4j07n57fdfximwh7n-options.json.drv
  /nix/store/9mcyi50ng0n0mj3p9ycbwwqik9kixig6-python3.10-packaging-23.0.drv
  /nix/store/p8n5zl9238dyjpjabd5qki3yjqli7k5c-unittest-check-hook.drv
  /nix/store/p6cf5214asgbh2sxanmmhmnd25icjqr7-python3.10-tomli-2.0.1.drv
  /nix/store/cwgxp11lds8qjccgypx5gph3jg8m7a8l-python3.10-setuptools-scm-7.1.0.drv
  /nix/store/32yi4wlcnzl2knyyaclzjkdd6ndhscag-python3.10-py-1.11.0.drv
  /nix/store/v06z8c5aqz6z5nlkcr1r7s2nk2si9gqn-python3.10-flit-scm-1.7.0.drv
  /nix/store/hzf8p2dywgfcj46lylj12v46fidprgig-python3.10-exceptiongroup-1.1.0.drv
  /nix/store/i5zaj9bhx9khkgwx3ip9qc1f8zrxgmmg-python3.10-attrs-22.2.0.drv
  /nix/store/44vl7129qwrs0rch803p19rgpm61nlhi-version.patch.drv
  /nix/store/lliyqa4hqjrbpnygbxv8zmwybhz9b498-python3.10-pathspec-0.11.0.drv
  /nix/store/smirw6wcb4vyjxhf8mbfmyywf1h0y5by-python3.10-editables-0.3.drv
  /nix/store/swnjsr1akqyq9gxadgdahl0021l28qy3-python3.10-pluggy-1.0.0.drv
  /nix/store/lvzc60h26cwjvav7pv5y2pn522v4gm5h-python3.10-hatchling-1.13.0.drv
  /nix/store/ln6fmmmbxphkiwx8ncq6ym86g9c9gad8-python3.10-iniconfig-2.0.0.drv
  /nix/store/s5l2m323icc6bwfcfzqjhi18mjp7bc0d-pytest-hook.drv
  /nix/store/pvmydkn1zs7rajnikxgqwj6i402cc097-python3.10-pytest-7.2.1.drv
  /nix/store/3zxgjr7yzq6xfn8j5iyiiysn2hw52qmd-pytest-check-hook.drv
  /nix/store/g08pr42sc73sp72m8p9pisqf00m9wvm4-locations.json.drv
  /nix/store/h3yr0y2rn3zgi1ws00rsrpnvkm37mzb3-nixpkgs-lib-docs.drv
  /nix/store/lnvbg0ls3wm5f6n3p25l5z79xbs567rx-manual.epub.drv
  /nix/store/v51dmqrk5lfyxk6hi7zqpy0pvq4c5l6z-nixos-render-docs-0.0.drv
  /nix/store/aric7cifsba64v57gym0saxkz9bqzr6g-nixpkgs-manual.drv

```
