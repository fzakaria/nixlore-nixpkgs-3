From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bitstruct: 8.22.1 -> 8.24.2
Date: Tue, 03 Nov 2026 15:06:01 +0000
Message-ID: <554354.c6607329616@nixpkgs.nixlore.dev>
In-Reply-To: <554354@nixpkgs.nixlore.dev>
References: <554354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554354#issuecomment-6607329616
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261103150601.BICy6SjfV5rzrUuVMIedQKKoWkuH5q3KpAtgGDZTc-8@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 554354`
Commit: [`eeb5a88475ecdd5d48352a8cb9c5b98d9c0a6dce`](https://github.com/NixOS/nixpkgs/commit/eeb5a88475ecdd5d48352a8cb9c5b98d9c0a6dce) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eeb5a88475ecdd5d48352a8cb9c5b98d9c0a6dce..pull/554354/head))
Merge: [`388b8408f01ac4b7fd986748e9faaadca555d3ea`](https://github.com/NixOS/nixpkgs/commit/388b8408f01ac4b7fd986748e9faaadca555d3ea)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41651689231/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ff6jscz2fpk8y85nzmnkbi113ajmialj-python3.13-python-otbr-api-3.1.0-dist \
  /nix/store/q3mkyrl3mfzvz0nqbjh17wwk55rnq0r6-python3.14-bittensor-11.1.0 \
  /nix/store/spv0c18638w6dj7w12ihwj8mgrlsjhiw-python3.13-bitstruct-8.24.0-dist \
  /nix/store/5dm2fmmmlvrvnvf289kpkxpgi5wdavqy-python3.14-bittensor-11.1.0 \
  /nix/store/c2aynsva2hn2jwgym2rrxijs08nqxxi2-python3.13-web3-7.16.0 \
  /nix/store/z2s3xmx8knzc5j4fpfqdlh8l1sp0109l-echidna-2.3.1 \
  /nix/store/0ahy291s4441zgxbchyyl8mpyd36fpgx-python3.14-canmatrix-1.2 \
  /nix/store/6pwr6df9nvnvlh6w5bkrxlbbdc6ap1nn-asn1editor-0.8.0 \
  /nix/store/jg8lrh2wln4lbgcc6q6x0kafvzag917c-python3.14-cantools-45.1.2 \
  /nix/store/zq53cq6z58jglbb9054s6l789hbg5gaz-python3.14-eth-keyfile-0.9.1 \
  /nix/store/l7gm24iv8gc2mh22kgwvvb5brjll9ay7-python3.13-cantools-45.1.2-dist \
  /nix/store/riwvgdqpnn0ycnrqxdiy15vrkymi1cqx-python3.14-web3-7.16.0 \
  /nix/store/a31dldlf1rypd8a3s2psln7h73jhwigk-python3.13-eth-tester-0.13.0-beta.1 \
  /nix/store/gmn5xgpyip3b91kc93vlwd8v5vypw8c9-python3.13-asn1tools-0.169.0 \
  /nix/store/c75h38qs5808bw5s7h1rbnkc8hrvmhcf-python3.13-canmatrix-1.2 \
  /nix/store/yncsqmfnhcjpyl6kjhc8v929ynr1gj9d-python3.14-slither-analyzer-0.11.6 \
  /nix/store/r26p4csfkscyvyqczwvkchj45hk0bnq9-python3.14-cantools-45.1.2-dist \
  /nix/store/vlbfs59izlazmf49z3fkmh8r0lchknhh-python3.14-bitstruct-8.24.0-dist \
  /nix/store/sqjb0nkigmdwafr9297im2m1x6dw3wzw-python3.14-eth-tester-0.13.0-beta.1 \
  /nix/store/d6d3h2ypx84abj1mcml70lfzdpc37xfa-python3.13-bittensor-11.1.0-dist \
  /nix/store/c8gvsvkk9p3fma2641yc6ygsvyhn82mr-python3.13-eth-keyfile-0.9.1 \
  /nix/store/6fmzm6yq2yack8090xpiqqy5xcfwyaqm-python3.14-ldfparser-0.26.0-dist \
  /nix/store/vbsw9gwxbs7sllql90czis3lh63pzy9b-python3.13-ldfparser-0.26.0-dist \
  /nix/store/9gsw7mb8i2xr3j753q6h31sx0whydmnn-python3.13-eth-account-0.13.7-dist \
  /nix/store/dm9yikwrci1zibz4rbsxlvlb8nwyzinn-python3.13-web3-7.16.0-dist \
  /nix/store/pfg9v6725i4kayls0qvgl1ifq8mms1bh-python3.13-eth-keys-0.7.0 \
  /nix/store/b378p8hxknz7yjyycn4v56i45mlvrl53-python3.14-slither-analyzer-0.11.6-dist \
  /nix/store/5cwdhwa91w2k6424pjlv52l2jwwjahgj-homeassistant-test-thread-2026.10.4 \
  /nix/store/k01klsqiydj2n7xnnz1fzkkj6kd49lf4-python3.14-aardwolf-0.2.13 \
  /nix/store/hgmn7vqvdq1idy3haf3ywzaqp7w262v7-netexec-1.5.1-dist \
  /nix/store/vh6wy5xljfm1ixd9hvibcp71lx3ph2xa-python3.13-eth-keys-0.7.0-dist \
  /nix/store/rxg4y4sjnbfhqrm78nnkjwp01dz628y7-python3.13-aardwolf-0.2.13-dist \
  /nix/store/zlvzwrmnyf0n36sik4ya39p8fr4pf7mv-asn1editor-0.8.0-dist \
  /nix/store/hy3mr52k49fyzjk9n8qsfnp9rqw8bjpa-python3.14-eth-keys-0.7.0 \
  /nix/store/r8nb01zvyd7zfd2pn3gy6dyh5ila7nyl-python3.13-bittensor-11.1.0 \
  /nix/store/zfg4pk15i3xcsg3llrpxf89pwz43dvqz-homeassistant-test-otbr-2026.10.4 \
  /nix/store/wv3h9yfp8szl8cq14sj94l3q5g1sw5m3-python3.14-py-evm-0.12.1-beta.1-dist \
  /nix/store/h2qmn6dfbrxqqzl9smcp4c7rc20vlpf5-python3.13-slither-analyzer-0.11.6-dist \
  /nix/store/lb8wis7f1qrp9lqfcr9vaing1zkbvdii-python3.14-bittensor-11.1.0-dist \
  /nix/store/a1xzf7mr687xy33ljbyr7qnykgqpkyv4-python3.13-eth-keyfile-0.9.1-dist \
  /nix/store/h0l94c9q6b682wg9f8lkvyhcrbsn3lxn-python3.14-eth-account-0.13.7-dist \
  /nix/store/3mw9rrf3vdj65rq99wn6vpj1li5fv0bc-python3.13-ldfparser-0.26.0 \
  /nix/store/hrnxnm885z0gfq24jk77qlzs25vxwaqy-python3.13-python-otbr-api-3.1.0 \
  /nix/store/py2lfwxigrn5hb1mf74x6b32van8niav-python3.14-slither-analyzer-0.11.6-dist \
  /nix/store/gr2nqwdby718yhmsg8ci355wyz701hfh-python3.14-eth-keyfile-0.9.1-dist \
  /nix/store/5angyxn0dqahcf8iga57ihs8ffxpn2wm-homeassistant-test-homekit_controller-2026.10.4 \
  /nix/store/60i7xdkyn2r91rzzw1pq32yy1bg3pv9w-python3.13-slither-analyzer-0.11.6 \
  /nix/store/960dsa1p56zv0389w1vz4gx49z8k2yzd-python3.14-py-evm-0.12.1-beta.1 \
  /nix/store/fslfv7m7khwvvkn75y34c060k757m0dv-python3.14-python-otbr-api-3.1.0 \
  /nix/store/yyv03riyj0azm3gmn6g2v5dcyhdfcc1b-python3.14-web3-7.16.0-dist \
  /nix/store/w8x64rm7g1jfl6pdrqn7b3lnf9f49bqi-python3.14-canmatrix-1.2-dist \
  /nix/store/vlvsmir6iji9vkkzg34zqfdj7m8vvb9h-python3.14-trezor-0.20.2 \
  /nix/store/29wny4bh6ww2fi3dkc3l72d4db4qw0vh-python3.14-eth-account-0.13.7 \
  /nix/store/5wl3yqfak0aac5q0zj8m1jq4962jiar7-python3.13-asn1tools-0.169.0-dist \
  /nix/store/m4f85kcbklp4g8g3gi3fw12krxwlppm3-python3.14-python-otbr-api-3.1.0-dist \
  /nix/store/dmhb9qwb5ap52q81iqf74wzxa9ymcyss-python3.14-aardwolf-0.2.13-dist \
  /nix/store/p4wpx194ddqdz0cikcrqlc8y1fxk75r9-python3.14-ldfparser-0.26.0 \
  /nix/store/bfcyv145wi2j6kgi8xvsj7lm82j2v9sh-python3.14-bitstruct-8.24.0 \
  /nix/store/vasj9z4k8893z17p7p1ykq4i9bd8al8f-homeassistant-test-homeassistant_hardware-2026.10.4 \
  /nix/store/3lbnmk08p6qzw10cmnh9pp7r7i4kjwds-python3.14-asn1tools-0.169.0-dist \
  /nix/store/yirv3553lg0ckn1kvkpbzqnvjzwrzp7v-python3.13-eth-tester-0.13.0-beta.1-dist \
  /nix/store/kkm1ss09i2lzd9c05m8jmc9lhhfhnnbh-python3.14-eth-tester-0.13.0-beta.1-dist \
  /nix/store/yfnjphqa0kkwv4v10k7sj01fycw44hnd-python3.13-bitstruct-8.24.0 \
  /nix/store/pz2vrmyzdqj4jrw0zn6linbalndvmpra-netexec-1.5.1 \
  /nix/store/4mvnv72fq0kn8i8bagm2lymfp18y45g7-python3.13-cantools-45.1.2 \
  /nix/store/9ladzhmnrmxvwcd3hwy82awr8395qfmm-python3.13-py-evm-0.12.1-beta.1 \
  /nix/store/klxxba9ln4cl4cjl56nd2nagi89jvins-python3.13-canmatrix-1.2-dist \
  /nix/store/66anf96y5qzc0whailz0ayrxbiwfwalm-python3.13-py-evm-0.12.1-beta.1-dist \
  /nix/store/g3ya4h6p59nmz1mr68vgj8b4k8cs3ls8-python3.14-eth-keys-0.7.0-dist \
  /nix/store/296aa8jrv8fxafnm8f96zl52j4y3qnx7-python3.13-aardwolf-0.2.13 \
  /nix/store/kgq5bjizc1wxqb4641g1s9jryn69xy9d-python3.14-bittensor-11.1.0-dist \
  /nix/store/q76n6k8nz6a0ylcw06pnjk39m699rxm4-python3.14-trezor-0.20.2-dist \
  /nix/store/sa9k23lkly51sbsmp9y58886dw96hy29-python3.14-asn1tools-0.169.0 \
  /nix/store/na1jank60fm0m932wwf9gwjwph7hzldn-python3.13-eth-account-0.13.7 \
  /nix/store/lkf4lf1q8ph0r6w58wd4hjrzgfjf1gxd-python3.14-slither-analyzer-0.11.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gl3f0rnd98pjf01v14y185081zsiggzp-python3.14-py-evm-0.12.1-beta.1 \
  /nix/store/inj1vhn0lwga0zdl6rm6a0g5d31c4i57-python3.14-web3-7.16.0 \
  /nix/store/6xshccxnvpv1p8jacd7wnxajqa83kpn6-python3.13-asn1tools-0.169.0-dist \
  /nix/store/1dvscp47wj3ipdkarmhq774682grs4hm-python3.14-eth-keyfile-0.9.1-dist \
  /nix/store/7qgl2cj34gdwxlj5jhvcwbn64qj43d88-python3.14-bitstruct-8.24.0 \
  /nix/store/76z65676z5mcqkqvb574d2g85y7nq2yk-python3.13-aardwolf-0.2.13 \
  /nix/store/5c68as9n9wz2yvnk0ks5w1x42ppicjp2-python3.13-eth-tester-0.13.0-beta.1-dist \
  /nix/store/ihjydvwvsr2baxmh0ds60yhdc83rfai9-asn1editor-0.8.0-dist \
  /nix/store/3k0hp5gaawhgi44d01jpz0y2vrf3ykaw-python3.14-cantools-45.1.2-dist \
  /nix/store/q0qan83xax14a0dsh2b1if1awa6xmnm3-python3.14-bittensor-11.1.0 \
  /nix/store/v15hrc8cbjp0q7mdwf7f4mxi2zr6kl6l-python3.14-eth-keys-0.7.0 \
  /nix/store/0a5jnj83gzf8ryqqy2cwgnhmkyv683bf-python3.14-asn1tools-0.169.0 \
  /nix/store/5mm014839nsy6q040h4q4qddyv43z9rp-python3.13-py-evm-0.12.1-beta.1-dist \
  /nix/store/3j31xb1ppy725586knjfy9hf7qhyrm1k-python3.13-web3-7.16.0 \
  /nix/store/cd8lzyk6hg0zffz2ii5z4q0vcqgkxkp6-python3.13-asn1tools-0.169.0 \
  /nix/store/afw5gsx253l7hlajcvkf0q8gnmjwpflb-python3.14-ldfparser-0.26.0 \
  /nix/store/qjjyzcdwja7ivm31hhy80jzbgs9d459a-python3.14-slither-analyzer-0.11.6 \
  /nix/store/17mwqphh16pz0byz1hmsxi415y7v9vz4-python3.14-python-otbr-api-3.1.0-dist \
  /nix/store/grhq1l1x0p069wni1namq1czwnv5s9z3-python3.13-python-otbr-api-3.1.0-dist \
  /nix/store/i2kkqk32g9r7rvfklkx7xkhlbbwgd8yp-python3.14-eth-account-0.13.7 \
  /nix/store/11ihh6wvrjv041q4iiz49lvvza1z0mrd-python3.13-eth-keyfile-0.9.1-dist \
  /nix/store/rzrx993z1mnzjrjchil3whh2ln29bb3q-python3.14-bittensor-11.1.0 \
  /nix/store/fnymsjwkzrrz8g02vvalhr0dkjlqns6m-homeassistant-test-thread-2026.10.4 \
  /nix/store/m32via3ybxpwkrgrrc44r6hjg8lq66ii-python3.13-ldfparser-0.26.0-dist \
  /nix/store/2jik65l1yrqmnrggdkvvmjc864jh758p-python3.14-trezor-0.20.2-dist \
  /nix/store/ckvf1ilql29k2hhhk7lcv1n5y12fngiq-python3.13-ldfparser-0.26.0 \
  /nix/store/np5kwlz4dc2gg608iykan346n00xg2ha-python3.13-bittensor-11.1.0-dist \
  /nix/store/l3hlj1i0pw5kfs4dyfn62g9ih29cbyni-python3.14-canmatrix-1.2 \
  /nix/store/q1fapw7jr7i66vicv7nr0n90q3lnhlc9-python3.13-slither-analyzer-0.11.6-dist \
  /nix/store/b2nmgg50vwg5f0f539kama1i9p31sc78-python3.13-eth-keys-0.7.0-dist \
  /nix/store/rrzmbivdjwh7f9x8hf44q2w77xp1gbql-python3.14-slither-analyzer-0.11.6-dist \
  /nix/store/hfdznmlzx7ybfg50anyf3kgkpipzxzc0-python3.13-bitstruct-8.24.0 \
  /nix/store/hdm4m1njfpng4pamisxcfckm306966ad-python3.14-eth-keys-0.7.0-dist \
  /nix/store/3lajz34d825rrcl0l5sjflb6r33nd96m-python3.13-canmatrix-1.2 \
  /nix/store/90m6nmsn22hrgy7d8wrajqhzp4xi1ry5-python3.13-bitstruct-8.24.0-dist \
  /nix/store/9xbmvvds5hk8n1nzgg3l7h818bygb437-python3.13-canmatrix-1.2-dist \
  /nix/store/rni5997806zn62a4jmngv4aakl4sfhg1-python3.14-bittensor-11.1.0-dist \
  /nix/store/a9qan596adw9lyjnpkgk5rpm4g4i4ng7-python3.13-web3-7.16.0-dist \
  /nix/store/iry3kpyjfs0h9ab3mpmfyfpk689y2ala-python3.13-eth-tester-0.13.0-beta.1 \
  /nix/store/7adcbj4az3x0n8qfw4v377yy8hzw9faf-homeassistant-test-homekit_controller-2026.10.4 \
  /nix/store/ys1ilpqhpiik8sqg4vahhvdiaghjvw2b-python3.13-aardwolf-0.2.13-dist \
  /nix/store/px9w6vkp9xc6shv5ga9nc2k9f5ac84jf-asn1editor-0.8.0 \
  /nix/store/ygp0vafckzzcaspdpfwrp5bq8ihvb22j-python3.14-aardwolf-0.2.13 \
  /nix/store/6yqs11445rh2yrh034fjws8pdwqw1hff-python3.14-python-otbr-api-3.1.0 \
  /nix/store/75kd6gx1ll2s162zrjk4ypr64g61wa2l-python3.14-bittensor-11.1.0-dist \
  /nix/store/m9cc8phykx7njl88mz8fhm10m3jigcy6-netexec-1.5.1-dist \
  /nix/store/9zgyqxcn25fk5yrssgyrppnldcixs61m-python3.14-eth-tester-0.13.0-beta.1-dist \
  /nix/store/y1w4l11zwqb9igl2w7cpjv3czi2nkajz-python3.14-slither-analyzer-0.11.6-dist \
  /nix/store/yjjq76ba9qnw56rm4mc2qhiq1vacq9i7-echidna-2.3.1 \
  /nix/store/m4lp3i98w3a59lqpdf4aqll0xkaq25zr-python3.13-python-otbr-api-3.1.0 \
  /nix/store/gwjf75jv2p4j6088qzw4ij1brdxcs1y5-python3.14-py-evm-0.12.1-beta.1-dist \
  /nix/store/2frsb3r9az1jxc8jr4g3wpmb8hjij4kf-python3.14-cantools-45.1.2 \
  /nix/store/41xgr0m189zr9821a5hyjks36qc242va-python3.13-cantools-45.1.2 \
  /nix/store/zs2kdgvk07358ki50visv512a3gmfm9v-python3.14-web3-7.16.0-dist \
  /nix/store/lbkkz6fk7m8hvzh5s1y3mhxg8cbasqp9-python3.13-py-evm-0.12.1-beta.1 \
  /nix/store/3kpdfhdy7672ks22f0hdi1yib4s5b74d-python3.13-eth-account-0.13.7 \
  /nix/store/fj23ssilyyf0x0cjmnmm2rm51rj51z9a-python3.13-bittensor-11.1.0 \
  /nix/store/3ksi5amjqjwr5asa66cx5cal8ch7k4nd-python3.14-ldfparser-0.26.0-dist \
  /nix/store/vnn8nwwhmn57gvakrvb2p6pyy9nxw3c1-python3.14-canmatrix-1.2-dist \
  /nix/store/mvcxq5p419nb3zqw3rqih43f5bgfq9b5-netexec-1.5.1 \
  /nix/store/4rjjbgjz4k7lm73qdq5hgcrjqpqzyfmf-python3.14-asn1tools-0.169.0-dist \
  /nix/store/2gfcjrd3nzkj0h2ika1z6xr2s70n198q-python3.14-trezor-0.20.2 \
  /nix/store/caldknfgd318g6mh6pz9cly1rgmhjda4-python3.13-eth-account-0.13.7-dist \
  /nix/store/9ggg2cl4sq36nqrj6nbm3kg70q1sr4fs-python3.14-eth-tester-0.13.0-beta.1 \
  /nix/store/ypfn7ngad66habf0fhmxynyc5z6cadix-python3.14-eth-account-0.13.7-dist \
  /nix/store/2fav0339z3nkadrsj5rc479vagrpa030-homeassistant-test-otbr-2026.10.4 \
  /nix/store/rlhl7yhq1p3yhbi3ia4gw67clch74g77-python3.13-eth-keyfile-0.9.1 \
  /nix/store/scnq9bi8y1ahwvimzh4k777bj6xjg48k-python3.13-eth-keys-0.7.0 \
  /nix/store/hszrs2vnqd7vbz7a4b3a7b9q2w2jzw19-homeassistant-test-homeassistant_hardware-2026.10.4 \
  /nix/store/1dzh8c7lv7bvpp8xpfsg22m059myfpxx-python3.14-eth-keyfile-0.9.1 \
  /nix/store/9zjzy8psz5gkf4yqbzfwmyzh7azzwwyw-python3.14-bitstruct-8.24.0-dist \
  /nix/store/2d5mpc9yl9xar1h79qv8y90nivl25csj-python3.14-slither-analyzer-0.11.6 \
  /nix/store/lf8zbk8w9c03lq1qjzxadj99bcpl3h52-python3.13-slither-analyzer-0.11.6 \
  /nix/store/nw7m2wxy7gkhirpqrgal3a1y65gqzm8q-python3.14-aardwolf-0.2.13-dist \
  /nix/store/0qyswmf2589ii741x3lk6lrx6gqmpkp6-python3.13-cantools-45.1.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s7yalpij8j74dvl0mm466kfl378xk55m-python3.13-bitstruct-8.24.0 \
  /nix/store/yqcn3kxc140hq9w2wz141srdxqaapdvr-python3.13-slither-analyzer-0.11.6-dist \
  /nix/store/3kwi2dxfj326c9s82xgy108hnxq6bpaj-python3.13-eth-account-0.13.7-dist \
  /nix/store/rsdvgg87kksqnnqp3k3racsqcfj6wys4-echidna-2.3.1 \
  /nix/store/msq0n6nsjz1h6pnaqbyjz5c6p50npjbz-python3.14-eth-keyfile-0.9.1 \
  /nix/store/rjr54pm3wkfrizxbpw0y3s2vfmzl9lpp-python3.14-web3-7.16.0 \
  /nix/store/2hkkqr7xvjnmlrz16lw18kxs6101vqi4-python3.13-bitstruct-8.24.0-dist \
  /nix/store/lg44667d8amwpvyj52y7w61449c9sraj-python3.13-web3-7.16.0-dist \
  /nix/store/r476i5vj9cfkb413sqdwlwngg19zihq8-python3.14-eth-keys-0.7.0 \
  /nix/store/n3n1bdid96w4dawxqbk7caw7pnxfk7ln-python3.13-eth-account-0.13.7 \
  /nix/store/9mi184l93375a9dmjb5rrfsxajishn43-python3.13-asn1tools-0.169.0 \
  /nix/store/sawppfvnq1qfw10rpgrijdg9f1nlmz4v-python3.14-canmatrix-1.2-dist \
  /nix/store/nkl8i6phijjbp6z1a715g2j1grp3ymp8-python3.14-aardwolf-0.2.13 \
  /nix/store/yqv33fv6jd20zxccgfyzzzl366gfy50h-python3.13-canmatrix-1.2-dist \
  /nix/store/ahcqfzsh1jzp4ij4narh1f1sc8dx68ba-python3.13-ldfparser-0.26.0 \
  /nix/store/1z7pp44gym6c7da9vi7z8cigl844fp6c-python3.14-trezor-0.20.2-dist \
  /nix/store/ax8202hkiql64pcz1cx2z90dij69qspr-python3.14-bitstruct-8.24.0-dist \
  /nix/store/4izn6nl76r9h4gdng4lw26i8k2xf6fbp-asn1editor-0.8.0 \
  /nix/store/4kpg8ci22fymz9p9dp5n9bywij3fghsf-python3.13-python-otbr-api-3.1.0 \
  /nix/store/lwkgf0ndjcbxx8b2cxfx8w4mg3h9q6bq-python3.14-slither-analyzer-0.11.6-dist \
  /nix/store/xd06cy13ryrhw95rdmpy0svfmh55pqjw-python3.14-slither-analyzer-0.11.6 \
  /nix/store/ndjpz8fw4has1ymzbr055747zk4wv0vd-python3.14-ldfparser-0.26.0 \
  /nix/store/kaisw6dab09l7p9kwvzfwykkrhrxn8s1-python3.14-asn1tools-0.169.0 \
  /nix/store/rx101fa2cdqhbvd4gzzm4r3g2barcg7g-python3.14-eth-account-0.13.7-dist \
  /nix/store/nyb8a16s9207l97knbsdgrlskkwbdn72-python3.14-eth-account-0.13.7 \
  /nix/store/139cxw7jhzkrzvyr26dzndprsij17jrl-python3.13-eth-tester-0.13.0-beta.1 \
  /nix/store/xlnaa057fygb81qbbfar423vkprv81am-python3.14-web3-7.16.0-dist \
  /nix/store/w4g2zbp91n2s504bgmqi4dsds3gvxixc-python3.14-eth-tester-0.13.0-beta.1-dist \
  /nix/store/4ldmg6jbdrx5cbi2m2njw16w17166px4-python3.13-eth-keyfile-0.9.1 \
  /nix/store/va09a5yhksczywq39mqs8dg761j36h9s-python3.13-python-otbr-api-3.1.0-dist \
  /nix/store/z30gs5c8an14hc20cgq9v9gnm7pyqx00-python3.14-bitstruct-8.24.0 \
  /nix/store/jsm0mzbgw008wxb7q81rzy408fs2xhnv-python3.13-eth-keys-0.7.0 \
  /nix/store/bb8av8a487gfbn406w4fsbymp6pvd1wq-python3.14-python-otbr-api-3.1.0 \
  /nix/store/50jvla2icq53c30y1811rmf2ib826ddw-python3.14-slither-analyzer-0.11.6-dist \
  /nix/store/mj9m637vs8l435wd6sk8jk5i24n5zrah-python3.13-aardwolf-0.2.13 \
  /nix/store/ini13c0dymdkv1vhmw3hff5g6nw4wbgs-python3.13-canmatrix-1.2 \
  /nix/store/wkqkmg05xyk4dr2f79w07zsvrlbl7fvn-python3.14-trezor-0.20.2 \
  /nix/store/jji11f2h34hinvlrfsn8nca4xz1hjbq3-python3.14-slither-analyzer-0.11.6 \
  /nix/store/g7l9m5fix3hfl8llx4l27wcz7ijc23wm-python3.13-eth-tester-0.13.0-beta.1-dist \
  /nix/store/g3fa0379nmisgil1d4xi1cb3gbqnfl6w-python3.13-py-evm-0.12.1-beta.1-dist \
  /nix/store/4rjxj3iayqc0m02q65wjdhd94j473z4q-python3.13-web3-7.16.0 \
  /nix/store/664lk26k0w20zxmcnj49b94z1f7lgnkc-python3.14-asn1tools-0.169.0-dist \
  /nix/store/am2bjw9gb2yvdx02iif51qhn91wkllya-python3.13-asn1tools-0.169.0-dist \
  /nix/store/28pb0ghd9gfmh9kqdbpgwh4cf3agjp4k-python3.14-eth-keyfile-0.9.1-dist \
  /nix/store/gf6ra9bdsr9p6bp9yp7r6h0p17dkj0jg-python3.14-python-otbr-api-3.1.0-dist \
  /nix/store/4hnvzj1jvs21hxhrxsjmpj8qpmvc8ghp-python3.14-aardwolf-0.2.13-dist \
  /nix/store/rw3fniryyxay5d0lc7y8r08j7bk4fxkq-python3.14-eth-keys-0.7.0-dist \
  /nix/store/57ld19fmms9s8zyyfc048nslw3nlpvlb-python3.13-eth-keys-0.7.0-dist \
  /nix/store/c1dfkkkhijv4kfr22chp0g2xmmxqc0a2-python3.14-py-evm-0.12.1-beta.1 \
  /nix/store/905k5779v69jzsgdddvpz0wjmbmnn0q8-python3.13-aardwolf-0.2.13-dist \
  /nix/store/7803i48zvmy8zha4yrpcham9fsxg643y-python3.14-py-evm-0.12.1-beta.1-dist \
  /nix/store/ylhqffy9bw5zlw77j8dhl1y1hz62xymz-python3.14-canmatrix-1.2 \
  /nix/store/0p4g28y5q96jyp27dwy2fnyqdvyz4f0n-python3.13-py-evm-0.12.1-beta.1 \
  /nix/store/p819bm3mkqhlqmms9pn5ayzznwxpr7m2-python3.14-ldfparser-0.26.0-dist \
  /nix/store/xl7qfirjaw4dra9m1ai6jv3xz7q4j3ni-python3.14-eth-tester-0.13.0-beta.1 \
  /nix/store/yy594b846174alp2wqqmir24d73nb4fc-asn1editor-0.8.0-dist \
  /nix/store/n5jr4narszwh91xhhayn5kg3v37k9mrg-python3.13-eth-keyfile-0.9.1-dist \
  /nix/store/d8pjqnksnaw1f4295lcryh02hplpcrd4-python3.13-ldfparser-0.26.0-dist \
  /nix/store/yqfx8rq4cqfy9hhbfn49g0c30scqrr4h-python3.13-slither-analyzer-0.11.6
```
---
### `x86_64-linux`

  :white_check_mark: 40 packages built:

- btcli
- echidna
- python313Packages.aardwolf
- python313Packages.asn1tools
- python313Packages.bitstruct
- python313Packages.bittensor
- python313Packages.canmatrix
- netexec
- python313Packages.cantools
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
- python314Packages.bittensor
- python314Packages.canmatrix
- python313Packages.eth-account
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
- asn1editor
- tests.home-assistant-components.homeassistant_hardware
- tests.home-assistant-components.thread
- tests.home-assistant-components.homekit_controller
- tests.home-assistant-components.otbr
- trezorctl

---
### `aarch64-linux`

  :white_check_mark: 40 packages built:

- btcli
- echidna
- python313Packages.aardwolf
- python313Packages.asn1tools
- python313Packages.bitstruct
- netexec
- python313Packages.bittensor
- python313Packages.cantools
- python313Packages.eth-account
- python313Packages.eth-keyfile
- python313Packages.eth-keys
- python313Packages.eth-tester
- python313Packages.ldfparser
- python313Packages.py-evm
- python313Packages.canmatrix
- python313Packages.python-otbr-api
- python313Packages.web3
- python314Packages.aardwolf
- python314Packages.asn1tools
- python314Packages.bitstruct
- python314Packages.bittensor
- python314Packages.canmatrix
- python314Packages.cantools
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
- python313Packages.slither-analyzer
- asn1editor
- tests.home-assistant-components.homeassistant_hardware
- tests.home-assistant-components.thread
- tests.home-assistant-components.otbr
- tests.home-assistant-components.homekit_controller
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
