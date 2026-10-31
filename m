From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lxml-html-clean: 0.4.5 -> 0.4.8
Date: Sat, 31 Oct 2026 12:31:52 +0000
Message-ID: <496137.c6543394328@nixpkgs.nixlore.dev>
In-Reply-To: <496137@nixpkgs.nixlore.dev>
References: <496137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496137#issuecomment-6543394328
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031123152.KDl9u-HmJobuPERhW4uJaGuMyOSR2Te16Nprn04Zxkw@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 496137`
Commit: [`8be7dffc17a07514cc35d456427cbba754eb8579`](https://github.com/NixOS/nixpkgs/commit/8be7dffc17a07514cc35d456427cbba754eb8579) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8be7dffc17a07514cc35d456427cbba754eb8579..pull/496137/head))
Merge: [`8990d489c0aeda3781f235687f21dfd948e33986`](https://github.com/NixOS/nixpkgs/commit/8990d489c0aeda3781f235687f21dfd948e33986)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41194666776/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9rc7xdjj0wm5wlqxi3x53mnnp0zk5cb5-blink-qt-7.1.3 \
  /nix/store/vc2rdyjx1yls9hkmvqnr1zrgkyadhm8b-python3.14-lxml-html-clean-0.4.6 \
  /nix/store/w2m6gpqqi9yl2w1z8ydahgqk2p31xfhn-python3.14-html-text-0.7.1-dist \
  /nix/store/xi3apivsc028h81irsj7phj5paj3xg6r-python3.14-extruct-0.18.0 \
  /nix/store/wxrdj1ahmhvjakkmlmgag1i50anq8y7p-python3.14-pywebcopy-7.1-dist \
  /nix/store/ipd66i3d052jf6vg7q026f3c43vmb5y3-python3.13-html-sanitizer-2.7-dist \
  /nix/store/lbb7wqbhfj0knq6x4rix4w5nvg8kbji4-python3.13-nicegui-highcharts-3.5.0 \
  /nix/store/knd52ffsdqqj9s0rja8p6rwqiwc0iaka-qutebrowser-3.7.0 \
  /nix/store/jw660xqmayfvf0843w53pb0wys0sqvy4-python3.14-justext-3.0.2 \
  /nix/store/a0l7ms3ba841gwbbyf4hidml4jf0xba0-python3.13-readability-lxml-0.9 \
  /nix/store/slrd3a8f98in6nhskr3bzlkfw20s9mby-python3.13-justext-3.0.2 \
  /nix/store/xzz14fcxhj8whflh7ffc0p94rihvnbd9-python3.13-newspaper3k-0.2.8-dist \
  /nix/store/yd0026x0pms0y2lacwprwa1ffc3c799l-python3.14-recipe-scrapers-15.13.0-dist \
  /nix/store/k2g3r0vfqb6c7l4v4kvs1cjzcd3kwmja-python3.13-nicegui-highcharts-3.5.0-dist \
  /nix/store/50d40a24chj9zy905qvxdd23pw8rhsma-mealie-3.29.0 \
  /nix/store/hf51mh347s8vchzzs689za99a4m3zj8v-python3.13-lxml-html-clean-0.4.6-dist \
  /nix/store/gcdsngr7gcd45mkb8zhpa1c3gwi050jm-python3.13-trafilatura-2.3.1 \
  /nix/store/df4sncwi67rhhj1ykpgw96klamgw0njm-python3.13-readability-lxml-0.9-dist \
  /nix/store/8c1d8fg9aq82yqhx5sc9fjwqvsw5a33b-python3.13-extruct-0.18.0-dist \
  /nix/store/2qsby5xkc22rbsp9c80z2a61x2djm6lz-qutebrowser-3.7.0-dist \
  /nix/store/n46mcfy1v7sxfvi48bdsww97zcg5gciz-odoo-19.0.20260104-dist \
  /nix/store/v6cy8sgah4difphdf8ychvs3mkgi8gb0-odoo-18.0.20260420-dist \
  /nix/store/g5vcjb6jfdwxlrawlqs1abx87qjqadc1-python3.14-readability-lxml-0.9-dist \
  /nix/store/qpx30nvvhpvh6rs94v986jv9klb417fp-offpunk-3.2-dist \
  /nix/store/hl25c8vpydycr7lv4vp80zgyy4jpwbrn-python3.14-recipe-scrapers-15.13.0 \
  /nix/store/s2jjklsgsnvrj8z90jifc3ingqkjw97r-python3.13-recipe-scrapers-15.13.0-dist \
  /nix/store/v2vlvfwxj9rhm2wyqv8rngwqiv40k4m6-odoo-18.0.20260420 \
  /nix/store/5xz71wfai241mj4ynb7icl8sj1794ivf-changedetection-io-0.53.6-dist \
  /nix/store/va7gl6x9zw0xy3wc5ihy2hzknw7ymq7p-python3.14-html-sanitizer-2.7-dist \
  /nix/store/n3m70flv11m70v42x7qfxqrzbr4azm6w-blink-qt-7.1.3-dist \
  /nix/store/snnpzgvxh3ny6nhpwky8lck33clh9ymy-open-web-calendar-1.51 \
  /nix/store/f8b0qxbww16bzd30x5kwcsas7pija0x2-python3.13-recipe-scrapers-15.13.0 \
  /nix/store/j6j350ak5v4rvkm2f35i2ld0bawx918b-python3.14-newspaper3k-0.2.8-dist \
  /nix/store/c1czrga3h1mzbv4kl1nw6db6jdljvrz1-python3.13-newspaper3k-0.2.8 \
  /nix/store/rc47dclv87m0fg8i7r7qk9v6iih51bx3-python3.13-html-sanitizer-2.7 \
  /nix/store/6a3hhih6chjlf25g7xhxqqi6bnjkgxks-python3.14-pywebcopy-7.1 \
  /nix/store/xxwkj8ncp4ba543wd86v7rrzck1q7jvw-python3.13-html-text-0.7.1 \
  /nix/store/zsd7qlf3lb26r27mqxdqgc0544d56zff-python3.13-pywebcopy-7.1-dist \
  /nix/store/sw5fqm4k5rnknvigivha6pjcwk4annwr-python3.14-justext-3.0.2-dist \
  /nix/store/n5p74sa0gwrk6pxy5mh52gz1ixljwgda-open-web-calendar-1.51-dist \
  /nix/store/rgy6hiq32vh5xzml941x34zk57y67344-python3.14-trafilatura-2.3.1 \
  /nix/store/n97rjplamd0zdy1ippsnzk77diqs58vg-python3.13-nicegui-3.17.1-dist \
  /nix/store/m9ffb69z1gcbjmk51vklyiymiyzwsbvi-sylkserver-6.6.0 \
  /nix/store/qg8vbrls4nir2ay6j3kcfv0zpd2l679f-python3.13-html-text-0.7.1-dist \
  /nix/store/n4v1j53vpcm2y0ma9wnzqd5zgmrkslqd-python3.13-nicegui-3.17.1 \
  /nix/store/rb9v8rwbqbmscmphjdbf3hmxk8m184dm-newelle-1.5.0 \
  /nix/store/pjkg8hyhrblsk2j17v8zhw6jspkwdwll-gnome-feeds-2.2.0 \
  /nix/store/1l9ar5y5z7yah5hi62rdpznn2si7x4qs-python3.14-nicegui-highcharts-3.5.0-dist \
  /nix/store/7frjv6xf9zhipsj8bqq5a637s19br74q-python3.14-extruct-0.18.0-dist \
  /nix/store/2rv60pghqbz936109a0irlhp55dx3427-python3.14-nicegui-3.17.1-dist \
  /nix/store/3k016qxgdjp5pyra03d9680ifv73g24g-python3.14-trafilatura-2.3.1-dist \
  /nix/store/a7jfg69r8ndcl41xmnh9ff5f8p7i1rp4-python3.13-pywebcopy-7.1 \
  /nix/store/vmzhzbr8rmvaisamrp58py3f2s8x42df-offpunk-3.2 \
  /nix/store/p95d5b96vsmjqsi2gyhgx9aad4d7sc4j-odoo-19.0.20260104 \
  /nix/store/9zdkl01807mlcfi6zkgndhw13iiblgic-sylkserver-6.6.0-dist \
  /nix/store/qvw9g5k8lh9bda4m7d9y7y26ng6r9xnp-python3.14-nicegui-highcharts-3.5.0 \
  /nix/store/2mrhg22nh6dzfxjwhwvj1yfcdmxizslh-python3.14-nicegui-3.17.1 \
  /nix/store/f1nlchvvjkgfb7ny396nhpjjmz1b81cs-python3.13-justext-3.0.2-dist \
  /nix/store/cfhj5b0wb70n06wa0dlfnbgqg6iqawah-mealie-3.29.0-dist \
  /nix/store/27hz4rl2v2vfjbnq0vi5w1j595njnjl7-python3.14-tandoor-recipes-2.6.13 \
  /nix/store/7wbm8gdm3df9nck9dy247aciiqa9slm1-python3.14-lxml-html-clean-0.4.6-dist \
  /nix/store/ip8dw706w7r60r3pb23jgdm94bfg0nq8-python3.14-newspaper3k-0.2.8 \
  /nix/store/i3vd7dqmy4awrci7hnb80snpwgzydngx-python3.14-readability-lxml-0.9 \
  /nix/store/krmcrx5dyaja38fvgw6v5jzsyc6ki23q-python3.14-html-text-0.7.1 \
  /nix/store/9932h0rywix5p79rh8yxi4kkbn0zf87f-python3.13-lxml-html-clean-0.4.6 \
  /nix/store/8hkxnplyw5wgqpjai7n008aq5sip9h92-changedetection-io-0.53.6 \
  /nix/store/yij2z7i2425jj5rf99vfj3iswgnd159d-python3.13-extruct-0.18.0 \
  /nix/store/njxzfwy0k70sgacysclncg90bmm3lx3k-python3.13-trafilatura-2.3.1-dist \
  /nix/store/qvxicd3rjhh7xaykajsd121zwkrl5j7x-python3.14-html-sanitizer-2.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c0qnq4zdjy09a41d7v9ynjf3vsq4vqwz-python3.13-readability-lxml-0.9 \
  /nix/store/6cnzcrkrwxcyfhr724hasb968jqyl8k2-python3.13-html-text-0.7.1-dist \
  /nix/store/7qw05x3d4g5v5g0ms7zs54ih6frd85vi-python3.13-justext-3.0.2 \
  /nix/store/fi7qnnqhpr1k2hbmykgrn5b2ans1kz0g-python3.13-html-sanitizer-2.7 \
  /nix/store/hzam8jq410jf5444qw94zafki7lwp38x-python3.13-trafilatura-2.3.1 \
  /nix/store/fnjhc26ny2nkr2h91wakd0z25c28ap6i-python3.14-pywebcopy-7.1-dist \
  /nix/store/kl2lj1sq65147q11r03m3ih7sa8mxx37-blink-qt-7.1.3-dist \
  /nix/store/q3mfn6mx14w4lncsr68ybvdqynzcfrcn-python3.14-html-text-0.7.1 \
  /nix/store/d2167krsllycias9r2w0zpaxs10d5hrw-python3.13-newspaper3k-0.2.8-dist \
  /nix/store/achfk60zb7xvl9p6a2h0bl1p8xzzypy0-python3.14-recipe-scrapers-15.13.0-dist \
  /nix/store/5mpay3p8j044icfhwiwp48hwfjn7aavm-python3.14-html-text-0.7.1-dist \
  /nix/store/rx6yy1w9ivi4gqqz1qn91039n4wnbm14-python3.13-html-sanitizer-2.7-dist \
  /nix/store/srmm38a4dvsfnjs8s12n4w7ambpdc9hg-python3.13-nicegui-highcharts-3.5.0-dist \
  /nix/store/7pnx68n329r9lg1xq2gramxnhk0dlizq-sylkserver-6.6.0-dist \
  /nix/store/1sfy12ccl72djmyd5xydsbk0ymcz0pah-python3.14-recipe-scrapers-15.13.0 \
  /nix/store/avq59dhsp454bpx53s5a7c1p72hzrazl-qutebrowser-3.7.0 \
  /nix/store/39q0phn8gy0mb3pkqkfc3mvbwczfrnbc-odoo-18.0.20260420-dist \
  /nix/store/zlw56w0k6pzy3sk0kpip11przq19yylz-python3.13-newspaper3k-0.2.8 \
  /nix/store/98nwgarnj60zaiwv470k4ag8q3ki17km-qutebrowser-3.7.0-dist \
  /nix/store/zqp2r5pmyyk9qcc35v5qcks497x8abna-python3.13-extruct-0.18.0 \
  /nix/store/k4765dn7zhrghcqand6ssv6d77r4vrz3-python3.13-readability-lxml-0.9-dist \
  /nix/store/744wn02hgk44xr7w60dlr9fi2jmkbdgl-python3.14-pywebcopy-7.1 \
  /nix/store/yh7c80b9hbn6raaqwabzldvmvpj779i8-python3.14-justext-3.0.2 \
  /nix/store/hf743rqxly7hxdwq644is1np1mcjzgs2-blink-qt-7.1.3 \
  /nix/store/q8ya03b0in8brxpgfqngh6pxihbq145k-python3.14-readability-lxml-0.9 \
  /nix/store/4r25p35r1r3zyyvc6r00gcgaycvx5bab-python3.13-recipe-scrapers-15.13.0 \
  /nix/store/p35sa08fzdpqf3gsmlnvz9q0x92b6zmi-python3.14-nicegui-3.17.1 \
  /nix/store/7xhzhv2pps6df81r1vgax863ddan2xii-python3.13-pywebcopy-7.1 \
  /nix/store/35wycg4si386xmpzpbqhvrah81mj50ni-gnome-feeds-2.2.0 \
  /nix/store/p3s95bf4pk8pvlfwslw36q9hbc6arpsj-offpunk-3.2-dist \
  /nix/store/90nn6q7dnigal74l210abkhx4k36qp03-open-web-calendar-1.51 \
  /nix/store/va03gqxsxjighn9pdawrrjkdzid4flad-python3.13-nicegui-highcharts-3.5.0 \
  /nix/store/0xwyxckzqbn97mpx1qxz6yf7n0rnfa9q-python3.14-readability-lxml-0.9-dist \
  /nix/store/pkjdpvfagp6c3b1nydwq3bc8z3jlfjmc-changedetection-io-0.53.6-dist \
  /nix/store/n0ncn45d32n0vz1kl4vp3xpqxqx468q1-python3.14-trafilatura-2.3.1 \
  /nix/store/3p6vq66p7j8fbgdmj33yh4lgsnj4p42p-python3.13-nicegui-3.17.1 \
  /nix/store/yyjhhq199iwf62gs6g933asing3w7vi4-changedetection-io-0.53.6 \
  /nix/store/z6cgp2glcanqll46d4791fzir1ph7pkd-open-web-calendar-1.51-dist \
  /nix/store/nwshhgl0fz9ni1yi6mn716s31b6kl06k-python3.13-extruct-0.18.0-dist \
  /nix/store/m7mffmiz8vd4ydwxa4b09zjkx16m7b2h-python3.13-recipe-scrapers-15.13.0-dist \
  /nix/store/icp9sgyvz911g92fb8h9r28gswc3xffa-python3.14-html-sanitizer-2.7 \
  /nix/store/d9w0dgb7say35hy8jc1h7cq2l3b6k867-python3.13-trafilatura-2.3.1-dist \
  /nix/store/wkxgw47nqzzmaabmkzwd9c7a2n0xp4r1-odoo-18.0.20260420 \
  /nix/store/sazsc5gr788sdfplcs3qyl17bnqb2r47-python3.13-html-text-0.7.1 \
  /nix/store/1kj8vk94nakkpb209w4mw84kabcr1n97-python3.14-nicegui-highcharts-3.5.0-dist \
  /nix/store/3bi7znk9xk79xriv9amvgd56v9mf7ikp-python3.14-newspaper3k-0.2.8 \
  /nix/store/i3prax60xw18n00x70z9lllf87gqn971-python3.14-lxml-html-clean-0.4.6-dist \
  /nix/store/8yxxq5jjwa55hza29mqbrh04p53y7449-python3.14-tandoor-recipes-2.6.13 \
  /nix/store/bjrnbdxkb2nbcw6z39rypan9ggnysbxa-python3.13-lxml-html-clean-0.4.6 \
  /nix/store/mw4vc50g0f638qy9i98cib3y5zh9cw5j-python3.13-lxml-html-clean-0.4.6-dist \
  /nix/store/c13arlyvmnixliq1jkiif1v54m4xnhh1-python3.13-pywebcopy-7.1-dist \
  /nix/store/4z9rm5bqa4i6ajcr36gd0yjdr1mshz1l-python3.14-newspaper3k-0.2.8-dist \
  /nix/store/27hrk07hli5nsiljlcv2h3fwxdv0bb27-python3.14-lxml-html-clean-0.4.6 \
  /nix/store/i9smii57da9jkvkvlxbpphcnldjwh8jm-python3.14-justext-3.0.2-dist \
  /nix/store/s5xllw5s0g3lb7iikd1d43nsj102ybyx-python3.14-trafilatura-2.3.1-dist \
  /nix/store/lkhx561r5nmlgzzwmlf0avrq3glvvn8h-odoo-19.0.20260104-dist \
  /nix/store/5w3pc2snb93ks4icg8yhp4mdr90g0sd6-offpunk-3.2 \
  /nix/store/qmssgdg1hdkblhb1yr38ngikc39qx8bv-mealie-3.29.0-dist \
  /nix/store/kcvak1n64hazkwavqwq1h4p6pkhjcqw9-python3.13-justext-3.0.2-dist \
  /nix/store/ib888c7wjnn34vr03sfqqp8wyx79q5s0-python3.13-nicegui-3.17.1-dist \
  /nix/store/20g73k731mwy7mpb327a315i1ys6wjj5-odoo-19.0.20260104 \
  /nix/store/m5rql3q709h330fxmj61m47hrrga9c8q-python3.14-nicegui-highcharts-3.5.0 \
  /nix/store/2vzlj42jd51mqfscmzdyznpzpfi691p5-mealie-3.29.0 \
  /nix/store/9bsm4n0ahzlrfaq60146ki56zlirzimp-python3.14-extruct-0.18.0 \
  /nix/store/xf2fqvxgllva1mgcdxdd6sg04v8jkj4r-python3.14-nicegui-3.17.1-dist \
  /nix/store/0yd2nz39bmsjnrkcrwpcdx4rd21b17fm-sylkserver-6.6.0 \
  /nix/store/c0ra61f24rgwmw9gznhh7kc2klz209j1-python3.14-html-sanitizer-2.7-dist \
  /nix/store/mlnvf5xfly0jqzdvycv4i0kcl3ng186b-python3.14-extruct-0.18.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hwrgh9c7iqflawp6x6x3r2k02yadh7bs-offpunk-3.2-dist \
  /nix/store/7s88jrsbm3rg2snc6ifwh5w3wpk6rg4n-python3.13-newspaper3k-0.2.8-dist \
  /nix/store/bgjhrwz653axyn0y32m9in0jh6xm9w6x-python3.13-extruct-0.18.0 \
  /nix/store/vkff86wkdng123wsvb66xd6b56zdyvrr-python3.14-lxml-html-clean-0.4.6-dist \
  /nix/store/pfzx8gnvwp2lk7nc2119pvj9ih7wx0ki-python3.13-html-sanitizer-2.7-dist \
  /nix/store/59ypp7f7v7jbzb7p9y93i8b1qxriskq3-python3.13-recipe-scrapers-15.13.0 \
  /nix/store/qfg82dr9bypjq59q7i5rpd80qgzzmsxm-python3.14-nicegui-3.17.1 \
  /nix/store/wa0i095ssqw5irc6z0pr4y1b7q1hk0p3-python3.14-lxml-html-clean-0.4.6 \
  /nix/store/sq2j709kpqa5xwrrs39gsi05qcbs63wh-python3.14-recipe-scrapers-15.13.0-dist \
  /nix/store/407h94697m074ljwknmiy0qzgc052gvk-python3.14-extruct-0.18.0 \
  /nix/store/2iczir87f2a4dnd9g212fz6hbp270h8z-offpunk-3.2 \
  /nix/store/5nglciybgd3fca263093q1npsq312a9d-python3.14-newspaper3k-0.2.8-dist \
  /nix/store/cpb6zwdqd6j4rqv8ny17kvii0jsm889d-python3.14-justext-3.0.2-dist \
  /nix/store/prhn0qlwdncwa5zim14xaiyzb7xg5rdz-changedetection-io-0.53.6 \
  /nix/store/n8sm4b79gzz8va3daw1myj86rmjz8air-python3.13-nicegui-3.17.1 \
  /nix/store/mj8dn888nql6c566awxdbrhshzp5cr6c-python3.13-extruct-0.18.0-dist \
  /nix/store/85n2rih6srzv26mj108wd35ilbq8ljgy-python3.14-nicegui-3.17.1-dist \
  /nix/store/wlrbwsa1zpzjfpdvaxkdmrnz6ffzzljb-python3.14-justext-3.0.2 \
  /nix/store/39fvk8hp7lbcy3zx2hrnfamga5kvgim5-python3.14-trafilatura-2.3.1 \
  /nix/store/nbqrpb2bg0bbq3f7al3047m85g8y35z3-python3.14-readability-lxml-0.9-dist \
  /nix/store/0gry5jzvhnqvrf8i1af8kcrv954y6vbw-python3.13-recipe-scrapers-15.13.0-dist \
  /nix/store/akvgkbyyz9x3najhrg76mkrrjpdvc63r-python3.13-nicegui-highcharts-3.5.0 \
  /nix/store/qc74710m05nkfs1sb35h5v344jy3z225-python3.13-newspaper3k-0.2.8 \
  /nix/store/x6qa22w2m0dybdlhw9k54qfhgx4nly5v-python3.14-trafilatura-2.3.1-dist \
  /nix/store/zi21ldv4blr9ysxf57cspflsxc2v0bp1-python3.13-justext-3.0.2-dist \
  /nix/store/aw1akjpgslf26x5parww3ffh3w5y9idc-python3.14-pywebcopy-7.1-dist \
  /nix/store/h93p2g9y7afawwf5ain2rq4kzgy3ivbn-python3.14-nicegui-highcharts-3.5.0 \
  /nix/store/6hpzag4bsd5nq2qp27cwfn0qc66p5fl0-python3.13-readability-lxml-0.9 \
  /nix/store/c3w8893ji4w99s0iyinz8m37z65716aq-python3.13-html-text-0.7.1 \
  /nix/store/22kpskds3p5gzmznw6ffqp46bapcl0w9-python3.13-nicegui-3.17.1-dist \
  /nix/store/psivnc6hzi5w25di22chz85lldbcdzyx-python3.14-extruct-0.18.0-dist \
  /nix/store/iznf8glnwcynqn83qlz86kfdkpgzg87x-python3.13-pywebcopy-7.1 \
  /nix/store/0c16pld92kpl55jk7h2p2a3as7rsxwrz-python3.14-html-sanitizer-2.7-dist \
  /nix/store/mkz7ra3d97sz4vjz0zrz7zj0yhpnwnmw-python3.13-pywebcopy-7.1-dist \
  /nix/store/yy10vicc9swf4xdk1i3v35dja0spgkk9-changedetection-io-0.53.6-dist \
  /nix/store/qrdjxczbmqk9v0hpfx2d1jk2lcmlywjh-python3.13-nicegui-highcharts-3.5.0-dist \
  /nix/store/z8zlxvjr6kxlqv8fxway1cj8xbx76bj6-python3.14-tandoor-recipes-2.6.13 \
  /nix/store/jsr3v4hnzgiddh43j7r667j4k4av1r7i-python3.13-justext-3.0.2 \
  /nix/store/m3ar5b3bjn8kvmlb7d05llqd23q7zy09-python3.14-html-sanitizer-2.7 \
  /nix/store/i8acyhf7fbcwjb6zmfg1x22vrcr11hmn-python3.13-readability-lxml-0.9-dist \
  /nix/store/l9rzcbdqawc3vdgfh18xvygzy5pfrh07-python3.13-trafilatura-2.3.1-dist \
  /nix/store/dam87mhiyg21h1jdwff87w0593m3rcsi-python3.14-html-text-0.7.1 \
  /nix/store/s7y0iyzxg60b5vsrqnhhvq8grrls99a8-python3.14-pywebcopy-7.1 \
  /nix/store/280czh5ikzch7n05w2srpg2bkp098g5i-python3.13-html-text-0.7.1-dist \
  /nix/store/78a8p20cijswid56y1bm87ima0rfpvc9-python3.14-html-text-0.7.1-dist \
  /nix/store/9b7f1xg1g3bsr1i2k0x7wp83ry3y5sj3-python3.13-lxml-html-clean-0.4.6-dist \
  /nix/store/il1d8zxljd5hb3kqvzgnh3h68ipj0fk6-python3.13-html-sanitizer-2.7 \
  /nix/store/k52m9kql4bsx2rhzxqnsicy7i9pry2zk-python3.14-newspaper3k-0.2.8 \
  /nix/store/jr325xhpnk35q7s5j0qbsa2b9kmk1v7l-python3.14-recipe-scrapers-15.13.0 \
  /nix/store/4vxdaclhc4n2l1d6lfjfgrjg0s6m1m6f-python3.14-readability-lxml-0.9 \
  /nix/store/h33ky8lf59kali81xlbn305gj5wa7yc7-python3.14-nicegui-highcharts-3.5.0-dist \
  /nix/store/jvdkdlmbykcj04rxwdlb560jyh7mbx89-python3.13-trafilatura-2.3.1 \
  /nix/store/34iq36vlx9g0qy2yw38vf9kaahdamdxz-python3.13-lxml-html-clean-0.4.6
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- archivy
- cai

  :white_check_mark: 36 packages built:

- changedetection-io
- gnome-feeds
- blink-qt
- mealie
- odoo18
- offpunk
- odoo19
- open-web-calendar
- python313Packages.extruct
- python313Packages.html-text
- python313Packages.justext
- python313Packages.lxml-html-clean
- python313Packages.html-sanitizer
- newelle
- python313Packages.newspaper3k
- python313Packages.pywebcopy
- python313Packages.readability-lxml
- python313Packages.recipe-scrapers
- python313Packages.trafilatura
- python314Packages.extruct
- python314Packages.html-sanitizer
- python314Packages.html-text
- python314Packages.justext
- python314Packages.lxml-html-clean
- python314Packages.newspaper3k
- python314Packages.nicegui
- python314Packages.nicegui-highcharts
- python314Packages.pywebcopy
- python314Packages.readability-lxml
- python314Packages.recipe-scrapers
- python314Packages.trafilatura
- python313Packages.nicegui
- python313Packages.nicegui-highcharts
- sylkserver
- qutebrowser
- tandoor-recipes

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- archivy
- cai
- newelle

  :white_check_mark: 35 packages built:

- changedetection-io
- gnome-feeds
- blink-qt
- mealie
- odoo19
- offpunk
- odoo18
- open-web-calendar
- python313Packages.html-text
- python313Packages.justext
- python313Packages.lxml-html-clean
- python313Packages.html-sanitizer
- python313Packages.extruct
- python313Packages.newspaper3k
- python313Packages.pywebcopy
- python313Packages.readability-lxml
- python313Packages.recipe-scrapers
- python313Packages.trafilatura
- python314Packages.extruct
- python314Packages.html-sanitizer
- python314Packages.html-text
- python314Packages.justext
- python314Packages.lxml-html-clean
- python314Packages.newspaper3k
- python314Packages.nicegui
- python314Packages.nicegui-highcharts
- python314Packages.pywebcopy
- python314Packages.readability-lxml
- python314Packages.recipe-scrapers
- python314Packages.trafilatura
- python313Packages.nicegui
- python313Packages.nicegui-highcharts
- qutebrowser
- sylkserver
- tandoor-recipes

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- archivy
- cai
- mealie
- qutebrowser

  :white_check_mark: 27 packages built:

- changedetection-io
- offpunk
- python313Packages.extruct
- python313Packages.html-sanitizer
- python313Packages.html-text
- python313Packages.justext
- python313Packages.lxml-html-clean
- python313Packages.newspaper3k
- python313Packages.nicegui
- python313Packages.nicegui-highcharts
- python313Packages.pywebcopy
- python313Packages.readability-lxml
- python313Packages.recipe-scrapers
- python313Packages.trafilatura
- python314Packages.extruct
- python314Packages.html-sanitizer
- python314Packages.html-text
- python314Packages.justext
- python314Packages.lxml-html-clean
- python314Packages.newspaper3k
- python314Packages.nicegui
- python314Packages.nicegui-highcharts
- python314Packages.pywebcopy
- python314Packages.readability-lxml
- python314Packages.recipe-scrapers
- python314Packages.trafilatura
- tandoor-recipes
