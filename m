From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bitstruct: 8.22.1 -> 8.24.2
Date: Fri, 23 Oct 2026 09:46:41 +0000
Message-ID: <554354.c6362124212@nixpkgs.nixlore.dev>
In-Reply-To: <554354@nixpkgs.nixlore.dev>
References: <554354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554354#issuecomment-6362124212
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023094641.4A8SsbfTER5cgwRUPXbkWBP6wyIlQ6vpthCakMd7EPU@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554354`
Commit: [`57e47e6281afaa1cb4a681f052700eb67ca82c11`](https://github.com/NixOS/nixpkgs/commit/57e47e6281afaa1cb4a681f052700eb67ca82c11) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/57e47e6281afaa1cb4a681f052700eb67ca82c11..pull/554354/head))
Merge: [`66c924b0fcd4844fe922874e00bf245d1efd2dfc`](https://github.com/NixOS/nixpkgs/commit/66c924b0fcd4844fe922874e00bf245d1efd2dfc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39930045493/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b24hsiim1jldgzpqb3pxl9vzqnmlbx84-asn1editor-0.8.0 \
  /nix/store/sxxfjllg9sziqwsi1pqak094676hahx9-homeassistant-test-homeassistant_hardware-2026.10.2 \
  /nix/store/aczvml8a3y3miqhyz7np4kjmg8iviv2m-python3.13-asn1tools-0.167.0-dist \
  /nix/store/cp0f69kzq0xyy5nqjhzsx8kv93h70l53-python3.14-asn1tools-0.167.0 \
  /nix/store/nw76vgkbn2jhi2lkg5w2fki9p1dng7yv-python3.14-aardwolf-0.2.13 \
  /nix/store/bpb13lk3vy3gfip185y2rmmfkj1yxsxl-python3.13-web3-7.16.0 \
  /nix/store/j0r4yfajv5kkxaf9bc6bsnbrlw566x7p-homeassistant-test-thread-2026.10.2 \
  /nix/store/wcfxc5xnywlq95lz3glc6h8wp4akizz7-python3.14-aardwolf-0.2.13-dist \
  /nix/store/lsq19hr3p3hin37xcpnsdam91arz6s76-python3.14-python-otbr-api-3.1.0 \
  /nix/store/wzgc6wf03002mj7bc7x5k4zigwykqxda-python3.13-web3-7.16.0-dist \
  /nix/store/zvxw6305s4z1hb5z18jiw0l8nvvfm37w-python3.14-canmatrix-1.2 \
  /nix/store/qjsinhq890kcp9868v283hryqkga5232-python3.13-cantools-41.4.3-dist \
  /nix/store/f3zqcn4qq01wfvmczlhhpwalkny37i5s-python3.14-slither-analyzer-0.11.6 \
  /nix/store/dwmrwj3jgfa8z0rmb6mp5vc2nm5cng2n-netexec-1.5.1 \
  /nix/store/ffnglc160zp7rkcw3qla2n5xm9nn8b5w-python3.14-bitstruct-8.23.0-dist \
  /nix/store/547vrgjqhzcxhz84d48wc6sk7niq4rrb-python3.14-eth-tester-0.13.0-beta.1-dist \
  /nix/store/3zq45kwfdql6zyrdm50sk3gr3gvlkbfn-python3.13-python-otbr-api-3.1.0 \
  /nix/store/mfzf2wfnv5z36rhwnb0yib47zaz5qx7k-python3.14-web3-7.16.0 \
  /nix/store/710bxll3l11977ba0205p76q0cfafr2m-python3.14-eth-account-0.13.7 \
  /nix/store/bqax7g5f7mk6ssaryrnv6ykp79fdj1f9-python3.13-bitstruct-8.23.0 \
  /nix/store/6nmr8m5iyzy73qpnmra7pmybkilyyj40-python3.13-aardwolf-0.2.13 \
  /nix/store/l64jyr21r61b8m3w0zyqkbqb7ql9vkbc-python3.14-slither-analyzer-0.11.6-dist \
  /nix/store/9ij0hxj91jdx0paymh86a1g6jkj679wp-python3.14-web3-7.16.0-dist \
  /nix/store/2v3ilai45pkfg072m4qz3bnh88avs1fx-python3.14-python-otbr-api-3.1.0-dist \
  /nix/store/3sdwaiby809i7wpipx1rybgs85kz533k-python3.14-ldfparser-0.26.0 \
  /nix/store/pg8cmprc6zy79bxjc1k2szfkziy3jdwf-python3.14-cantools-41.4.3 \
  /nix/store/9gynl180vgfi65kyp4pi638lwxk4wlq1-asn1editor-0.8.0-dist \
  /nix/store/y7p4g5s66qnkg0lihr46x1k97a5r1wyx-python3.14-ldfparser-0.26.0-dist \
  /nix/store/g9ri82zllk4l7f4jfd6grpgpqmamrqzp-python3.13-ldfparser-0.26.0 \
  /nix/store/q5bkgf5n5ncbzjz93iib5gx8nql2sh41-homeassistant-test-otbr-2026.10.2 \
  /nix/store/n58ddx8v2z1aylfd6hdxvhxy1wjnszdg-python3.13-slither-analyzer-0.11.6 \
  /nix/store/fp0k7r20x6c94rbqv70d0k03hn9nshm5-python3.14-eth-tester-0.13.0-beta.1 \
  /nix/store/875jk1kp92b1r29nj3mi8154vdk27r51-python3.13-ldfparser-0.26.0-dist \
  /nix/store/3avk4mdlk77s7185229ig0nf19rypwya-python3.13-asn1tools-0.167.0 \
  /nix/store/js5i25msgn40jmwc0ibsw28317ikq00j-python3.14-asn1tools-0.167.0-dist \
  /nix/store/xgff16dl8jssbfjmxy8dbpymjv1p3b5a-python3.13-py-evm-0.12.1-beta.1-dist \
  /nix/store/gjxki7d1ppc82ps5745mbq9f1vxljf6c-python3.13-slither-analyzer-0.11.6-dist \
  /nix/store/2cxdphyfwn82msi6nc4inx005dxj8vh3-python3.14-cantools-41.4.3-dist \
  /nix/store/mrpw6wyfbbpja25allccxwdmmzk5439c-python3.13-eth-tester-0.13.0-beta.1-dist \
  /nix/store/79ymw0lc8pbkx06yqbklygl565rxr78h-python3.14-eth-keyfile-0.9.1-dist \
  /nix/store/ry64wh5ndaxd6ngnrnk0y5ihvlbnvirb-python3.14-slither-analyzer-0.11.6-dist \
  /nix/store/rnnck8j3xcyh9d6y05696gf9klijq93n-python3.13-eth-keys-0.7.0 \
  /nix/store/x6zmc2m5vyjzm8r1kd9ib62lx84dylmf-python3.14-eth-account-0.13.7-dist \
  /nix/store/gjgb67n0d3jrhi6gd6nss5zd5yv71lp6-python3.14-eth-keys-0.7.0 \
  /nix/store/d2bm82b3v521xn2sql2wx22qgyqszjgv-python3.14-slither-analyzer-0.11.6 \
  /nix/store/wggas5naqkndy7x04xwp18j0p9a1wirc-python3.14-py-evm-0.12.1-beta.1-dist \
  /nix/store/lydhhb417hp1jfydrz395mivrj91sfsw-homeassistant-test-homekit_controller-2026.10.2 \
  /nix/store/vx8i52kjpnp3g4s99gvnw5rjzw14dgmw-python3.13-python-otbr-api-3.1.0-dist \
  /nix/store/phj6cmh3h70ahpgg3cnkjg4v8qcir9bv-python3.13-eth-account-0.13.7 \
  /nix/store/m3cldpzpd6a66pcqiy0gwvv1xf8wg7wx-python3.14-canmatrix-1.2-dist \
  /nix/store/l04ihmywzsganh5jrirmx91ccqdqx81c-python3.13-eth-keyfile-0.9.1 \
  /nix/store/qw1waw0nywv5ghvnfnva51rkayg7fva2-python3.14-eth-keys-0.7.0-dist \
  /nix/store/l9zpdrh177c6mabmxl0n00vx3z0910jb-netexec-1.5.1-dist \
  /nix/store/bia2cig5f2nrqfybrllqfkjrsnrgw4dd-python3.13-eth-keys-0.7.0-dist \
  /nix/store/1df3b4iq1na6lbv757j019mb2lcvxac7-python3.13-aardwolf-0.2.13-dist \
  /nix/store/92z25w4nm5wl14hxjvr3j55isj5fnnv8-python3.13-canmatrix-1.2-dist \
  /nix/store/jnfwbj9a1473yvs8si6ly2dyyaqrjddb-python3.13-eth-tester-0.13.0-beta.1 \
  /nix/store/2d2rr3jm1cwwpi8xmg3kgic2613ci976-python3.14-trezor-0.20.2 \
  /nix/store/v32rnzgc0ps0jx7zh0wsbfvvv2qxs3lc-python3.13-bitstruct-8.23.0-dist \
  /nix/store/vaxfhln2j3gx9smdmvykhd51rh0widij-python3.14-eth-keyfile-0.9.1 \
  /nix/store/grgn0znw7s33sc1wh5c8qj2fv1qvlfyk-python3.13-canmatrix-1.2 \
  /nix/store/bkfy6997b7a5lrv7cvhfckarzdr205r5-python3.13-py-evm-0.12.1-beta.1 \
  /nix/store/dla63j1r4jzh2018l6chfh09ilr3hxwi-python3.13-eth-account-0.13.7-dist \
  /nix/store/va8pmfa3p2ckalyr1k0l0mc64s620y11-python3.14-py-evm-0.12.1-beta.1 \
  /nix/store/xwg9ll5yzkfvd0zzzyhrdflssljapix3-python3.13-cantools-41.4.3 \
  /nix/store/770qplbdv77cbdghmz2q3fqdhl2b13bq-echidna-2.3.1 \
  /nix/store/q6xc9bfl5nq4r9j6gwadl8pz3fbqwnfj-python3.14-bitstruct-8.23.0 \
  /nix/store/29b7x981ajj9zskkcb40235pynxh39ic-python3.13-eth-keyfile-0.9.1-dist \
  /nix/store/akc8cmpbhxg8jg2qchnci6jrll6bgxmn-python3.14-trezor-0.20.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a2r3phgj7mx7xcn1gkqnxmgyfcvwgh72-homeassistant-test-otbr-2026.10.2 \
  /nix/store/p1g9bji44i0gw9503zspnb46w934s5pj-asn1editor-0.8.0-dist \
  /nix/store/0c1clvn7ps0hangjbpwl3g3l5j9j2rrd-python3.14-eth-keyfile-0.9.1 \
  /nix/store/si3dxyxp16qi4ghxvpgv3gi4m07k3733-python3.13-web3-7.16.0-dist \
  /nix/store/r94y79wjllrr0apyk6jnz20c8hhqhqg9-homeassistant-test-homekit_controller-2026.10.2 \
  /nix/store/8z1czykniphk1sd7sc6hzfam8h1zg80j-python3.14-aardwolf-0.2.13-dist \
  /nix/store/87hgz5k5zswpw4zq4x754kljrvkzm5yn-python3.13-bitstruct-8.23.0 \
  /nix/store/v2lppcqwfnljv2x4i3iknf341ahspy40-python3.14-slither-analyzer-0.11.6-dist \
  /nix/store/76ahbfdncgcj5va1l5kslwp9n70lnaaa-python3.13-ldfparser-0.26.0-dist \
  /nix/store/189djx2sk72h1pyhcz6vf3vnifiph4fm-python3.14-trezor-0.20.2-dist \
  /nix/store/ni974v9cpnyanb99d8jrg83265rxql7p-python3.14-ldfparser-0.26.0-dist \
  /nix/store/1rw2yll1f07rpfah3lf77sbcf422r3qq-python3.13-aardwolf-0.2.13-dist \
  /nix/store/vic39sr4fkbf3d4fjyfz3b5gf5zr4mam-python3.13-py-evm-0.12.1-beta.1 \
  /nix/store/jg72m3n291sljzf0c538lhj24kchb0df-python3.14-python-otbr-api-3.1.0-dist \
  /nix/store/177lnf0n3l0hl2wk8797y3k50qxdd07w-python3.13-cantools-41.4.3 \
  /nix/store/m6g9l8ygwdzligxfnxr7imdvagn5dh07-asn1editor-0.8.0 \
  /nix/store/s1j045mf9rbbaf2kzcg7x31qnl2nplj9-python3.14-eth-account-0.13.7-dist \
  /nix/store/2wy4nvbssidj19z2077f4b4ph3f23f03-python3.13-bitstruct-8.23.0-dist \
  /nix/store/2wg435dv8nqpld25bl6ml7fmprsicm9f-python3.14-eth-tester-0.13.0-beta.1-dist \
  /nix/store/9js39c9mhn78laklwhx443xwnbrixfkg-python3.13-eth-account-0.13.7 \
  /nix/store/yybqk7g08412mkxsa2rfns65jrbyq41j-python3.14-asn1tools-0.167.0-dist \
  /nix/store/nrma9p7ljxmpc6w55s3pmgl69lxa9j60-python3.14-ldfparser-0.26.0 \
  /nix/store/qbhk7an8vssnvgcqwnvkkbsdka3ibldr-python3.14-py-evm-0.12.1-beta.1-dist \
  /nix/store/p3nkyv55pad4hhz9vbgcl9xvh3gdnvhg-python3.13-web3-7.16.0 \
  /nix/store/azcgh1i80qnnarfyakskaxqmih105179-python3.14-slither-analyzer-0.11.6-dist \
  /nix/store/pz4x50srr709ma7m1f69cs7hhh17fgdf-python3.13-slither-analyzer-0.11.6-dist \
  /nix/store/0sy0yhm3fmc5c4ldjqn3x4az1a4nmc5y-python3.13-canmatrix-1.2-dist \
  /nix/store/03fhhxfw79bb5hfawrhjam9s6pfa9bwq-python3.13-cantools-41.4.3-dist \
  /nix/store/bkl654zfxq6af9bb47qps5pig7c9ynfh-python3.14-canmatrix-1.2-dist \
  /nix/store/6da8q2japwidi7j2kfi9vj3w3i7az5mw-python3.14-slither-analyzer-0.11.6 \
  /nix/store/q16s1a6bisfl9jfyc9grnc46xxqhyn48-python3.14-eth-keys-0.7.0 \
  /nix/store/j4vnpjiv1bm6pxkfpk04irh5083wlspc-python3.13-eth-tester-0.13.0-beta.1-dist \
  /nix/store/2d13kmkz3m8fl6a7wf0wrnjnvycfzkzr-python3.13-python-otbr-api-3.1.0 \
  /nix/store/rgxf68pcgci2511lhl0ds334l2vigljf-python3.14-cantools-41.4.3-dist \
  /nix/store/ccqlzcqhkvqipa9rv3qav5kdczxcwx1y-python3.14-bitstruct-8.23.0-dist \
  /nix/store/dll9a4g9vvccx98il1r4h5rmvqw71dy8-python3.14-canmatrix-1.2 \
  /nix/store/9krz288aalvnzpp0z5j2ig7xs6g7ajzf-python3.14-web3-7.16.0 \
  /nix/store/czbmymgj6ri90marb4zmzl1rjg3iksws-python3.14-web3-7.16.0-dist \
  /nix/store/jh4pq165zsc569kyv1mnq2713vx91yjn-python3.13-eth-tester-0.13.0-beta.1 \
  /nix/store/zn3j53nn37qkm2ybia054d5nyq79scnf-python3.13-eth-keys-0.7.0-dist \
  /nix/store/67b2yzhx80wfpfn1b1akyd5imr9pyipp-python3.13-eth-keys-0.7.0 \
  /nix/store/pqm85bydkh39iaa0n4apck1rzv4m569j-python3.13-slither-analyzer-0.11.6 \
  /nix/store/k5lv8ah4kcsqm11mzqdkn6mi5hrk1lim-python3.14-trezor-0.20.2 \
  /nix/store/4wavbddh2l56f5y5kzhc5z5n0kz92f96-python3.13-eth-account-0.13.7-dist \
  /nix/store/2syxb531mna2gm012fmf5y4954ydf0pk-python3.14-eth-keys-0.7.0-dist \
  /nix/store/np1p5949hii5rxm3b8yrvjhab1mrh6lq-python3.14-asn1tools-0.167.0 \
  /nix/store/n789iwxly5ra998xjsdhzaw8ah9c7ndc-homeassistant-test-thread-2026.10.2 \
  /nix/store/gjr70gx6ab0wf1qhzhwff8bb7kqak65v-python3.13-py-evm-0.12.1-beta.1-dist \
  /nix/store/701jilmlcrn2rdrsn0g4fzmncldxp6cv-python3.14-python-otbr-api-3.1.0 \
  /nix/store/vrc527w0i3r0szq8dyg66ibirm219kvz-python3.14-slither-analyzer-0.11.6 \
  /nix/store/fawsvq2a7104izir9418ygpf3nj5gfr6-python3.14-eth-tester-0.13.0-beta.1 \
  /nix/store/6rfzlb8y8dbv8zw1jrr5srycvbrbbj3x-netexec-1.5.1 \
  /nix/store/0r3jh7nwq01k4rs3h4ppc0r0kvd3cj64-python3.13-ldfparser-0.26.0 \
  /nix/store/8vcip8236k74j0mb212zg9l8amdjdwb2-python3.13-aardwolf-0.2.13 \
  /nix/store/jgx8pv2vxzwsgy931n12sggvx8fpx9yb-netexec-1.5.1-dist \
  /nix/store/1v717rkxgzmbfw9h2wgnswpl0cixmvpi-python3.13-canmatrix-1.2 \
  /nix/store/raalrmmzdx3b9gz1ykjnb89bjbxm90gd-python3.13-eth-keyfile-0.9.1 \
  /nix/store/kchdvsyarwwb7003vgy4l57mgcv68zh8-python3.13-asn1tools-0.167.0 \
  /nix/store/cy42had74mp85fhmwymd3jl1193zjysy-python3.14-py-evm-0.12.1-beta.1 \
  /nix/store/8fq81i9hcda2356zcki3m95c55c26cw2-python3.14-aardwolf-0.2.13 \
  /nix/store/zpm7yvwnfjjwsbbaa7yaiqn9x637yfk8-python3.13-asn1tools-0.167.0-dist \
  /nix/store/skfpcwzykx5gydq02lk8nmxz7jl4xmxa-python3.13-eth-keyfile-0.9.1-dist \
  /nix/store/m3n3pfw2czqm3mwxw3h00pwzqb4ywz1v-python3.14-bitstruct-8.23.0 \
  /nix/store/2y16vq61m6n4vwx753y0libr7dknbpbg-homeassistant-test-homeassistant_hardware-2026.10.2 \
  /nix/store/68684kw6pg4p9p9s92s89g0fbzpx41k6-python3.14-eth-account-0.13.7 \
  /nix/store/m11nmmav9vcqbzvkc2q1g1xbfwvr43hb-python3.14-cantools-41.4.3 \
  /nix/store/w0vkvl8rwp8347794qhlb6l2yzsx6ilf-echidna-2.3.1 \
  /nix/store/x6k18f5ys9mws2niwszviynibgznlky5-python3.13-python-otbr-api-3.1.0-dist \
  /nix/store/77pfdiknmimdz86avm801g3g6vp5424y-python3.14-eth-keyfile-0.9.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lk49llb5szd66bsifkwfxpi3w1wj0qkp-python3.13-bitstruct-8.23.0 \
  /nix/store/zyhicvfw5ylnadbbpcy80rm5ggss6fjj-python3.13-slither-analyzer-0.11.6-dist \
  /nix/store/a16jzr67jn3as371hl8iz61dlahvwixr-python3.13-eth-account-0.13.7-dist \
  /nix/store/xxkmpygqd9sawzwnga4ad8ca0w60imnx-echidna-2.3.1 \
  /nix/store/qi7vq6dk3n709f558a16r7ibxw3jw6lh-python3.14-eth-keyfile-0.9.1 \
  /nix/store/nyl8h52jjrns7lwqx26a3aslqnvdls46-python3.14-web3-7.16.0 \
  /nix/store/2l4mm89jr9b8aj9lrmq5c20sp4sziwnc-python3.13-bitstruct-8.23.0-dist \
  /nix/store/jv1axj0qvdvdd5vsyqdd9xl1lv8p4325-python3.13-web3-7.16.0-dist \
  /nix/store/gcpscpgd27l2wx63wyj2qzimg0alxa30-python3.14-eth-keys-0.7.0 \
  /nix/store/kyr6d7ys6jhllhjp2d3akcnlrlclhbhz-python3.13-eth-account-0.13.7 \
  /nix/store/2sh0yiiiycdzi4m292lcw9pv1rxy2f0d-python3.13-asn1tools-0.167.0 \
  /nix/store/mf7nxf0mha14cj5j7ql63pfc15qgzrjz-python3.14-canmatrix-1.2-dist \
  /nix/store/1hjn7wj7a976cpv73ffgavmw2cmg08k5-python3.14-aardwolf-0.2.13 \
  /nix/store/ypdr88dffjrqgqq0s0g9wfx7z6b26xdp-python3.13-canmatrix-1.2-dist \
  /nix/store/dfrzy1m2g6cq3v9rdk93ar8pnvrjadc9-python3.13-ldfparser-0.26.0 \
  /nix/store/vffs1cn4mzrqnpbgr713qanp2ncskghy-python3.14-trezor-0.20.2-dist \
  /nix/store/4fkgw73wpx7k1xs6y4i5fh8lsch7psda-python3.14-bitstruct-8.23.0-dist \
  /nix/store/0i1jnpbva4mcd9cwwaqkk2fidya2iwsa-asn1editor-0.8.0 \
  /nix/store/s2vav5nzc042b845mvdfdr4aa1wb4ki7-python3.13-python-otbr-api-3.1.0 \
  /nix/store/cnlgs72r2f2cl7qcaj6fkqq9h8khfkym-python3.14-slither-analyzer-0.11.6-dist \
  /nix/store/qah7sn1ybkc81q55iahal04m3xvmypg4-python3.14-slither-analyzer-0.11.6 \
  /nix/store/7q0dd84vv9nqywbv7g8aamdfj5x18zqc-python3.14-ldfparser-0.26.0 \
  /nix/store/qbdwasm7i8q929wlv4ifpqzcwqxp13ib-python3.14-asn1tools-0.167.0 \
  /nix/store/9rf8riwbqh9x22a366ysf4azsdqhvf7m-python3.14-eth-account-0.13.7-dist \
  /nix/store/q158g4c8kdkkqvf1wq09s2zilyx16kk8-python3.14-eth-account-0.13.7 \
  /nix/store/sdy9f64n47mn27sj8zf3djh3l1xabqsw-python3.13-eth-tester-0.13.0-beta.1 \
  /nix/store/n116hhnqk0wq17l4213bl1cid20bz171-python3.14-web3-7.16.0-dist \
  /nix/store/cxbx1bqsdafp7vhmw4rgd0i8zb3a5gg7-python3.14-eth-tester-0.13.0-beta.1-dist \
  /nix/store/x13r28xnqwacvy3m6757qkk4xr1dj265-python3.13-eth-keyfile-0.9.1 \
  /nix/store/991vjzqjjhrin47rsw5ynmvg7bqjndn5-python3.13-python-otbr-api-3.1.0-dist \
  /nix/store/6vplbk97r5xgrq3pm4jjxhagivpn1k2h-python3.14-bitstruct-8.23.0 \
  /nix/store/gpk50cpmgfjmsj8bib0sszn2jp3hjxh2-python3.13-eth-keys-0.7.0 \
  /nix/store/8wisp29r16mhl8cfix5pzhrz6l6h92fd-python3.14-python-otbr-api-3.1.0 \
  /nix/store/2md2m2vmqvj66cvn76a1jbq5b1j7djrd-python3.14-slither-analyzer-0.11.6-dist \
  /nix/store/vb16j39f8kxq7iha5mplpchsd9dryj32-python3.13-aardwolf-0.2.13 \
  /nix/store/zibw4f64r3vvy8qsh71nqyy2zamzrg3b-python3.13-canmatrix-1.2 \
  /nix/store/l427dr2kyy29m62mycp8xa49f7xi06gw-python3.14-trezor-0.20.2 \
  /nix/store/h1d955p1q5gcmc1wpxsc3iq06xd7ybbv-python3.14-slither-analyzer-0.11.6 \
  /nix/store/1gznhjawqid01vv75v4f9k91mwb6l377-python3.13-eth-tester-0.13.0-beta.1-dist \
  /nix/store/hjdksa3d2xqswda9wfci9d2irqdbgnnc-python3.13-py-evm-0.12.1-beta.1-dist \
  /nix/store/83qjhy6al1svcabmcxn0120g0n48vnr3-python3.13-web3-7.16.0 \
  /nix/store/vmdb13gmzha731a1yd63n3n049yhgx8r-python3.14-asn1tools-0.167.0-dist \
  /nix/store/m6fy9g71mkvag4729y3i30y020wm6d26-python3.13-asn1tools-0.167.0-dist \
  /nix/store/jgxm0cdprgq3da670p5yc6xmrynbf3m6-python3.14-eth-keyfile-0.9.1-dist \
  /nix/store/giinp77anbpyymzzg1gyx3zdzk973zis-python3.14-python-otbr-api-3.1.0-dist \
  /nix/store/7bnfyrihx9qcfmrjxmvbxf1kvk8id9ja-python3.14-aardwolf-0.2.13-dist \
  /nix/store/zz3zb5g21r1vw7irpw2xlqrsw2k6i0x6-python3.14-eth-keys-0.7.0-dist \
  /nix/store/4ajbnb972mg1xpkqm0vz9nmapailn7zs-python3.13-eth-keys-0.7.0-dist \
  /nix/store/6pjcai9nrkrnx0bhl73q7p9gvlq8zx0v-python3.14-py-evm-0.12.1-beta.1 \
  /nix/store/ahk32h3ziwx4wnkkdmdwcyl2zdd6ig9s-python3.13-aardwolf-0.2.13-dist \
  /nix/store/wdqarr0izs11gpyjg383nia2y70z658i-python3.14-py-evm-0.12.1-beta.1-dist \
  /nix/store/5gnh7whp37rl7ish219bw84b6fa57d4p-python3.14-canmatrix-1.2 \
  /nix/store/l6vg3jprh0pqiyz83gdqj9vvabzfnp2a-python3.13-py-evm-0.12.1-beta.1 \
  /nix/store/8rbfxv5y5szrzcd7cms9mkbz3sivzd4p-python3.14-ldfparser-0.26.0-dist \
  /nix/store/ngpma6qz3bdddsjllijr93jxjq6ryw3v-python3.14-eth-tester-0.13.0-beta.1 \
  /nix/store/nz26n3wr4hiq3cl5dz3663n28nl335cq-asn1editor-0.8.0-dist \
  /nix/store/4553cydr2kph3217a9r0py0zdf5i3bgc-python3.13-eth-keyfile-0.9.1-dist \
  /nix/store/qgwv47gzag31dfgi4migin5k7h954qb1-python3.13-ldfparser-0.26.0-dist \
  /nix/store/sdxzn8qp2wxf1ia67bkjy1a14a10mq0f-python3.13-slither-analyzer-0.11.6
```
---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- adscan

  :x: 3 packages failed to build:

- btcli
- python313Packages.bittensor
- python314Packages.bittensor

  :white_check_mark: 37 packages built:

- echidna
- asn1editor
- netexec
- python313Packages.asn1tools
- python313Packages.bitstruct
- python313Packages.aardwolf
- python313Packages.canmatrix
- python313Packages.cantools
- python313Packages.eth-account
- python313Packages.eth-keyfile
- python313Packages.eth-keys
- python313Packages.ldfparser
- python313Packages.py-evm
- python313Packages.eth-tester
- python313Packages.slither-analyzer
- python313Packages.web3
- python314Packages.aardwolf
- python314Packages.asn1tools
- python314Packages.bitstruct
- python313Packages.python-otbr-api
- python314Packages.cantools
- python314Packages.eth-account
- python314Packages.eth-keyfile
- python314Packages.eth-keys
- python314Packages.eth-tester
- python314Packages.ldfparser
- python314Packages.py-evm
- python314Packages.canmatrix
- python314Packages.slither-analyzer
- python314Packages.web3
- slither-analyzer
- python314Packages.python-otbr-api
- tests.home-assistant-components.homekit_controller
- tests.home-assistant-components.homeassistant_hardware
- tests.home-assistant-components.otbr
- tests.home-assistant-components.thread
- trezorctl

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- adscan

  :x: 3 packages failed to build:

- btcli
- python314Packages.bittensor
- python313Packages.bittensor

  :white_check_mark: 37 packages built:

- echidna
- netexec
- asn1editor
- python313Packages.bitstruct
- python313Packages.asn1tools
- python313Packages.canmatrix
- python313Packages.cantools
- python313Packages.aardwolf
- python313Packages.eth-account
- python313Packages.eth-keys
- python313Packages.eth-keyfile
- python313Packages.ldfparser
- python313Packages.eth-tester
- python313Packages.py-evm
- python313Packages.python-otbr-api
- python313Packages.web3
- python314Packages.aardwolf
- python314Packages.asn1tools
- python314Packages.bitstruct
- python313Packages.slither-analyzer
- python314Packages.canmatrix
- python314Packages.eth-account
- python314Packages.eth-keyfile
- python314Packages.eth-keys
- python314Packages.eth-tester
- python314Packages.ldfparser
- python314Packages.py-evm
- python314Packages.python-otbr-api
- python314Packages.slither-analyzer
- python314Packages.web3
- slither-analyzer
- python314Packages.cantools
- tests.home-assistant-components.homeassistant_hardware
- tests.home-assistant-components.thread
- tests.home-assistant-components.homekit_controller
- tests.home-assistant-components.otbr
- trezorctl

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- btcli
- python313Packages.bittensor
- python314Packages.bittensor

  :white_check_mark: 30 packages built:

- asn1editor
- echidna
- python313Packages.aardwolf
- python313Packages.asn1tools
- python313Packages.bitstruct
- python313Packages.canmatrix
- python313Packages.eth-account
- python313Packages.eth-keyfile
- python313Packages.eth-keys
- python313Packages.eth-tester
- python313Packages.ldfparser
- python313Packages.py-evm
- python313Packages.python-otbr-api
- python313Packages.slither-analyzer
- python313Packages.web3
- python314Packages.aardwolf
- python314Packages.asn1tools
- python314Packages.bitstruct
- python314Packages.canmatrix
- python314Packages.eth-account
- python314Packages.eth-keyfile
- python314Packages.eth-keys
- python314Packages.eth-tester
- python314Packages.ldfparser
- python314Packages.py-evm
- python314Packages.python-otbr-api
- python314Packages.slither-analyzer
- python314Packages.web3
- slither-analyzer
- trezorctl
