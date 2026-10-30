From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.domdf-python-tools: 3.10.0 -> 3.11.1
Date: Fri, 30 Oct 2026 12:01:54 +0000
Message-ID: <578900.c6522233389@nixpkgs.nixlore.dev>
In-Reply-To: <578900@nixpkgs.nixlore.dev>
References: <578900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578900#issuecomment-6522233389
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030120154.4800lSe79Oce4bLA4FXlePGLqdfSNsZfx8sU7WTlCYE@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 578900`
Commit: [`e0b1a140993fbb96000d6729962689bf6a650824`](https://github.com/NixOS/nixpkgs/commit/e0b1a140993fbb96000d6729962689bf6a650824) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e0b1a140993fbb96000d6729962689bf6a650824..pull/578900/head))
Merge: [`533effa982a987c693165a57900c24e0be021700`](https://github.com/NixOS/nixpkgs/commit/533effa982a987c693165a57900c24e0be021700)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41050307288/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9c1clb3c7i1gcf6m3mj2vr7h3iacwray-glasgow-0-unstable-2025-07-25-dist \
  /nix/store/21h2ri0a4qvhcdrvzjgnmf1r93wzzrvk-python3.13-sphinx-toolbox-4.3.1-dist \
  /nix/store/jdzlzb1wjhdqylhggm2l7svgiz4csami-python3.13-whey-pth-0.0.6 \
  /nix/store/zb0v6d7sgiccc333rk3kc9az4lp691hr-python3.14-apeye-1.4.1-dist \
  /nix/store/9y2rgcsgx0vv6c94m6liybpl25v2s47b-python3.13-sphinx-jinja2-compat-0.4.1 \
  /nix/store/zrri2gglspi34kvrxln8xpcmax3kkqy6-python3.14-dist-meta-0.9.0 \
  /nix/store/rrfsgp8g3y3y2525wv8ybhnjqaxh1kvq-python3.13-dist-meta-0.9.0 \
  /nix/store/mfq66rbir03cssgrkd6q10wq8aa0l09h-glasgow-0-unstable-2025-07-25 \
  /nix/store/in723ka3rh3vsk6ajbnpdl86l9mv1lxs-python3.14-apeye-1.4.1 \
  /nix/store/z74x22qsbf4zh59j9pg58r4ic55x8h7h-python3.14-enum-tools-0.13.0-dist \
  /nix/store/9w4xscan1hvzirg31hdh1q9gv4si13pb-python3.14-apeye-core-1.1.5-dist \
  /nix/store/4n8cvkdd3991d0nqdaicgkff2cr3zmgy-python3.13-domdf-python-tools-3.11.0 \
  /nix/store/b18ppf115n1h596k9ph0zhbqk04r4wgp-python3.13-sdjson-0.5.0-dist \
  /nix/store/8njls2f0w5r1094fz1k529qwd50ix850-python3.13-whey-0.1.1-dist \
  /nix/store/4d3r8frq2x6b5v9zaxy02xbg4ciq38jr-python3.13-dict2css-0.6.0 \
  /nix/store/w1nx9wddgmgxvqnf1k4yz7rcmwg1vcah-python3.14-consolekit-1.13.0 \
  /nix/store/a426p5j0hscfl54nig3g78s443hs6qly-python3.13-sphinx-toolbox-4.3.1 \
  /nix/store/72dwhg62prrgjkm7a9dyww0hzc20b9j5-python3.13-sdjson-0.5.0 \
  /nix/store/8k1vi4any66js4h6hhri1mnx6bvmbhdy-python3.13-apeye-core-1.1.5 \
  /nix/store/0wyrg80iv5l3a25z05v8vm9cf4qiidxg-python3.13-apeye-core-1.1.5-dist \
  /nix/store/96x8ja80as1x7iiczg31yqk12sww9xcz-python3.14-domdf-python-tools-3.11.0 \
  /nix/store/c11j1ip69fvb9wvbsnh6i8xrcd20m1sb-python3.14-whey-pth-0.0.6 \
  /nix/store/v2vdsqafz5fkzf2yl6686808yclccvdk-python3.14-pyproject-parser-0.14.0 \
  /nix/store/0gsqyy1rsb6ayxymw1ykq0gcb1g0vpc4-python3.14-pyproject-parser-0.14.0-dist \
  /nix/store/yklrzqnw211gi85vwify248v2az4zmm3-python3.13-enum-tools-0.13.0 \
  /nix/store/966jvjiv1d6zhc1rhn5y8ra8dwc00daz-python3.14-whey-0.1.1-dist \
  /nix/store/7c6szl0pbr6lwwzxj8jappcq8n798w4m-python3.14-sdjson-0.5.0-dist \
  /nix/store/9bhx8lfq4mik4wb2pg83jmj3yqlcbz4h-python3.14-sphinx-jinja2-compat-0.4.1-dist \
  /nix/store/mwmbqww5a3mrz8b8l0xy302zzg7yv8zb-python3.13-shippinglabel-2.3.0 \
  /nix/store/l67llq3sbxhh1fh77y47g7jfi9r2d8b8-python3.14-domdf-python-tools-3.11.0-dist \
  /nix/store/hya5pp08yj2v7m7gdbx9770c8gn7ckk5-python3.13-consolekit-1.13.0 \
  /nix/store/px0c8d4xvdval3mzcfiqcx6aygbmq7px-python3.14-shippinglabel-2.3.0 \
  /nix/store/lswqwdnyhwgkq629p3sxminx8sj8pkb6-python3.13-whey-0.1.1 \
  /nix/store/4m9kh6y7yk42ap09xgr9idcm83l69xza-python3.14-coincidence-0.6.6-dist \
  /nix/store/2xp4izi1mmq7gzckk26ljc9jji2mpf35-python3.13-dist-meta-0.9.0-dist \
  /nix/store/sw3kymqbr61sr685iv9ky13hw2yasvfy-python3.13-pyproject-parser-0.14.0-dist \
  /nix/store/6qw9gqb0lmvj8a3nbricr7fx3v5032kr-python3.13-pyproject-parser-0.14.0 \
  /nix/store/35nfkm8z0glw4x9fcjr9phlavj7xgfb5-python3.14-whey-0.1.1 \
  /nix/store/lvqc3l15rllniqnzscnpm76gzwjcn1ak-python3.14-dist-meta-0.9.0-dist \
  /nix/store/vcbnphzz1gxn9ak2n2zy3znc95msy9gm-python3.13-apeye-1.4.1-dist \
  /nix/store/rjj4afqmm09a2rxwr1l01mggrgq0d3yk-python3.13-coincidence-0.6.6 \
  /nix/store/0cmhq7n0fi4xdmpdk6f91fvqyhpfak5x-python3.13-consolekit-1.13.0-dist \
  /nix/store/49y95qv6ssifjyfafp8r4jn88x5y4f4g-python3.14-sphinx-toolbox-4.3.1 \
  /nix/store/2h0bwq90ihkc2yvwzc0qpjb5b6y05pyh-python3.14-dict2css-0.6.0-dist \
  /nix/store/yh2gbv4b9x9impcz6xs5vmv19xdjl8ag-python3.14-enum-tools-0.13.0 \
  /nix/store/p4rc9b94g24j6jgcj1rkz3xvrsp7bah0-python3.14-consolekit-1.13.0-dist \
  /nix/store/9bnlb1fc5dy42a4g4iyhdj16swvnvf24-python3.13-domdf-python-tools-3.11.0-dist \
  /nix/store/wwbzp6w8dqbia5lj0nrkg7dk0hck7xhb-python3.14-shippinglabel-2.3.0-dist \
  /nix/store/bhm1g316v7i4al0pi70rx9whw7c362bl-python3.14-dict2css-0.6.0 \
  /nix/store/p504yy59qdm6hq1j1561r1p0bjy052rv-python3.13-whey-pth-0.0.6-dist \
  /nix/store/im4shxy6wjd79cq7xmn0zifdw9j2sw2w-python3.13-apeye-1.4.1 \
  /nix/store/cljvajx119v9rri51wpf0ghy7k4wdz1g-python3.13-shippinglabel-2.3.0-dist \
  /nix/store/46b3pc01pxx63qb06vrncnr844490x13-python3.13-dom-toml-2.3.0 \
  /nix/store/b7kakc0l92iq60wkdx8311i7cf65agay-python3.14-apeye-core-1.1.5 \
  /nix/store/6hg5lg3axcy97wr17praiin26kqiyzzn-python3.14-dom-toml-2.3.0-dist \
  /nix/store/8qim7dzzlfhvzh7jhh4cy8l67a80iba8-python3.14-coincidence-0.6.6 \
  /nix/store/nxxcpk1sf0dz8mvcw715wcyxwl5j09xp-python3.13-sphinx-jinja2-compat-0.4.1-dist \
  /nix/store/gyphl6cg3ji4ixaqk1bnk7vyk7iki7y9-python3.14-whey-pth-0.0.6-dist \
  /nix/store/rgl4jpz2qpw2qspmdfi3k3hcrlgj5kjr-python3.13-dict2css-0.6.0-dist \
  /nix/store/n7id4a4xdwk3nwg413s1iq23232x85bz-python3.14-sphinx-toolbox-4.3.1-dist \
  /nix/store/la0236bh1zhrwz9riw2a0m83qcpwf361-python3.13-dom-toml-2.3.0-dist \
  /nix/store/bw4r2paxp6s42vlfr43xz4ayv98y1b4k-python3.14-dom-toml-2.3.0 \
  /nix/store/39xkkp374vxwx1p1syx9n99hy12jh1dy-python3.14-sphinx-jinja2-compat-0.4.1 \
  /nix/store/35mq5a5v90rq53cwir8r7rz92v12rs7h-python3.13-coincidence-0.6.6-dist \
  /nix/store/7j4d4flm1fg06jb7h8asnc3k88yn0zn2-python3.13-enum-tools-0.13.0-dist \
  /nix/store/xzc3afg8ck2785gmbslbb4zlmdx7yiqv-python3.14-sdjson-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i9nm64mkk8nlzb0dhnl0mx018jfsg8rf-python3.13-sphinx-toolbox-4.3.1 \
  /nix/store/n13dkicv2awhcx1h38jczj7iwd5nank6-python3.14-sdjson-0.5.0-dist \
  /nix/store/r7pqmfsi5njg3l49s19vrjpn55frcjbw-python3.13-whey-0.1.1 \
  /nix/store/2923l4rs49bcn4zxjmax1qzvfvqym1jn-python3.13-domdf-python-tools-3.11.0 \
  /nix/store/pwgl0srfrprc26gc9a0rsfka8vg9835i-python3.13-sphinx-jinja2-compat-0.4.1 \
  /nix/store/mp2sh52k3ggqxgav34f9fxsnaxql4mzv-python3.14-whey-pth-0.0.6 \
  /nix/store/7hgmhscjz6dnacsgiyjikv354l6n9qln-python3.14-coincidence-0.6.6-dist \
  /nix/store/39s5ng6jhr7yisr0vidfaq2qr4i0h15c-python3.13-enum-tools-0.13.0 \
  /nix/store/l4c5ryg25w9s9k2491b1drl59il2rbnf-python3.13-pyproject-parser-0.14.0-dist \
  /nix/store/2vnk2ksvd3xps05xc23fnnsl1yhfqm39-python3.13-enum-tools-0.13.0-dist \
  /nix/store/92idzvnha7f520ylaqr594npzq3lwmnm-python3.14-domdf-python-tools-3.11.0 \
  /nix/store/9v9c71ya9flf2zc893n9lglliz3sz7mr-python3.13-dist-meta-0.9.0 \
  /nix/store/rk1a9krmbq0z2a269nz59nbb3bwqshfl-python3.13-apeye-core-1.1.5-dist \
  /nix/store/4cq7mc92n7346mxdz2swv2f3plmlhlbv-python3.14-dist-meta-0.9.0-dist \
  /nix/store/x2cjjcp6gn4wm8i0b7m6d7pzr22a68l1-python3.13-apeye-1.4.1-dist \
  /nix/store/mv8qjc20ijflsxfd64861y5071786nvd-python3.14-enum-tools-0.13.0 \
  /nix/store/c48f76qy50m081yjzxqcmzhzyamig244-python3.14-dist-meta-0.9.0 \
  /nix/store/y7ql38p4irzwsw5jj5bariw31ya9m9nz-python3.14-consolekit-1.13.0 \
  /nix/store/dy2d3as0r5gk4a6fndbsdrjdkilad1cr-python3.14-sphinx-toolbox-4.3.1 \
  /nix/store/26dbk4mw1h11jjslhnf0acqgh4zr5wzi-python3.14-sphinx-jinja2-compat-0.4.1-dist \
  /nix/store/liz0riqvzrv794xsmbq99sscp3fphypx-python3.13-dist-meta-0.9.0-dist \
  /nix/store/innr92lfmscj4xvhb8v133vpvsz8d3h9-python3.13-dict2css-0.6.0-dist \
  /nix/store/6zlaaf9ai0f1plbxl2j5a3lgpqass6zb-python3.14-domdf-python-tools-3.11.0-dist \
  /nix/store/br01xq24awpq4l3xzwbphaaifkxg7ay6-python3.14-apeye-core-1.1.5 \
  /nix/store/0m5hcr7va9nan731nirpw02qqdvb9kyn-python3.14-whey-pth-0.0.6-dist \
  /nix/store/gxv0bkmdcan87nfs6lhs84bfd8vg0dkr-python3.13-apeye-1.4.1 \
  /nix/store/1l0msf5y35zlx6cgxlimkal1hy387jgh-python3.14-sphinx-jinja2-compat-0.4.1 \
  /nix/store/2ga2wbb9kbd1pxnjsb27kp0004nzlsj0-python3.14-sphinx-toolbox-4.3.1-dist \
  /nix/store/9dqihm1lmmv1d2vvahkj9fklxri9dh00-python3.14-dom-toml-2.3.0-dist \
  /nix/store/jcliy1clq32b684nrns0wrdvma6m0mnr-python3.13-apeye-core-1.1.5 \
  /nix/store/ga5ld31b8mq8jywhv0l7wvj2wq7ksgyr-python3.13-sphinx-toolbox-4.3.1-dist \
  /nix/store/6ra9klddzafqklijjyjn8gvm0ig0170b-glasgow-0-unstable-2025-07-25-dist \
  /nix/store/bak5h5mxxqydx26rbr5nh0anzr9is0fw-python3.14-whey-0.1.1-dist \
  /nix/store/0xnj5nv5v5bywh7izj8jvn73q8kkx33k-python3.14-sdjson-0.5.0 \
  /nix/store/j63wwx041mhyn01n4zx006dhsjp81zdr-python3.13-consolekit-1.13.0-dist \
  /nix/store/jrk7nkj6m1ndiz71f5pglwwcm4ajphlf-python3.13-shippinglabel-2.3.0 \
  /nix/store/7jv1dg1qk9sa982m49z71jpyz0as5ks5-python3.14-apeye-core-1.1.5-dist \
  /nix/store/060b8layyv3k6n4c8qm4i870bc9sb45c-python3.13-whey-0.1.1-dist \
  /nix/store/vfxnp708wk04x0pjpvj5ybfwic6xdxgj-python3.14-whey-0.1.1 \
  /nix/store/vg7hlg6jm3banar4z9z94p17zhwk88zm-python3.13-dom-toml-2.3.0 \
  /nix/store/x8vywjvf03dw1qd160724jzdyh7gys4p-python3.13-dict2css-0.6.0 \
  /nix/store/gb5p7gydvy5j44c5xjzx63cid7ic1bhq-python3.13-shippinglabel-2.3.0-dist \
  /nix/store/59k7xldj4ana2pp9wg3q9xfaqn2ybwzr-python3.13-sdjson-0.5.0-dist \
  /nix/store/f1dn9919dcp48z369s1xqilszq1pdjq5-python3.13-whey-pth-0.0.6 \
  /nix/store/pmi8v0fln7sn64r7mz6h70gc4b29ibd0-python3.13-pyproject-parser-0.14.0 \
  /nix/store/vxr3cgg8vry3lwzg0fzzg0nsam7qpb6f-python3.14-pyproject-parser-0.14.0 \
  /nix/store/vc35rz71308imc0ryp8nxvwyp3ggnap3-python3.13-whey-pth-0.0.6-dist \
  /nix/store/vk76fdip7j18ncaazw6wy0grl2m0mldy-python3.13-domdf-python-tools-3.11.0-dist \
  /nix/store/hv3qll31l27bv9y66n7f23i7yr8d97pr-python3.14-apeye-1.4.1-dist \
  /nix/store/ry3sgni94pn1ms718c5ld42a6168q51s-python3.13-consolekit-1.13.0 \
  /nix/store/cf495q3172z4a78bbkxsq15z22xabg58-python3.14-apeye-1.4.1 \
  /nix/store/57w0a1cf1k5n8cszllas2xakcahf2rp6-python3.14-dom-toml-2.3.0 \
  /nix/store/01flamijy9hy2gh9ka9albpihq92jpv6-python3.13-sdjson-0.5.0 \
  /nix/store/962hnk87dfpg44i15nb02g2rsa8psylq-python3.14-dict2css-0.6.0-dist \
  /nix/store/hmr9vlr4li78v52829wzyxbjbm443hqr-python3.14-dict2css-0.6.0 \
  /nix/store/8iv1xg3nbd2bmg3bfih18qm7ilg51fl2-glasgow-0-unstable-2025-07-25 \
  /nix/store/30k9grrd1i98xyks5ycm4q28k9vcx45y-python3.14-enum-tools-0.13.0-dist \
  /nix/store/am64gndq1qnbhg2if0lxjr83yv2y82ih-python3.13-dom-toml-2.3.0-dist \
  /nix/store/mq4whr44jh5jr4pgnwk1s40qyd5a61lk-python3.14-coincidence-0.6.6 \
  /nix/store/amd41y7rkgfwsqfn4z1a86ibgd88818g-python3.13-coincidence-0.6.6 \
  /nix/store/0xcp4f7bxgx1mall36vc9jg2dbkkgr61-python3.13-sphinx-jinja2-compat-0.4.1-dist \
  /nix/store/fn3i13n9qvpn3dxyn04h1w4jy0mg3rhc-python3.14-shippinglabel-2.3.0-dist \
  /nix/store/lv3pr9p9i4wacz730chw13l81nbc5dqb-python3.14-pyproject-parser-0.14.0-dist \
  /nix/store/jmbx96k5zyjrdlrbls5ddz4jd1bgiqgg-python3.14-consolekit-1.13.0-dist \
  /nix/store/s0x48la6m2dpzyzz7hyycwxagx3dpwzm-python3.13-coincidence-0.6.6-dist \
  /nix/store/mg5jc62ihlnfwcdkzr7bybb0gqn4cc7m-python3.14-shippinglabel-2.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j0l1c4rhipq788wfgfz96k4inz4c9xyp-python3.13-enum-tools-0.13.0 \
  /nix/store/3ssz74g1jhx0lbx1562ypagjzvqh44lq-python3.14-sphinx-jinja2-compat-0.4.1 \
  /nix/store/dkmapz8k4hl3a2r1ry6kmk5nnwid1x2d-python3.14-dom-toml-2.3.0 \
  /nix/store/7ynw8msyljjrl9ra9p3zya6chalr1kd8-python3.14-sdjson-0.5.0 \
  /nix/store/yrkpw80n2nfbjhqn301pya4q6v9jp18s-python3.14-sphinx-jinja2-compat-0.4.1-dist \
  /nix/store/66abf3qgip59yihd9m8hk8y8gbxr6g2p-python3.13-enum-tools-0.13.0-dist \
  /nix/store/l9fpwy5hxsxm8w7kmdv9wyv6hx3y9akh-python3.13-consolekit-1.13.0-dist \
  /nix/store/wgs0jh0zvq8hdng84v2pziar0q26imzn-python3.13-sdjson-0.5.0 \
  /nix/store/km42gj6vzqyavx05jxh49sfjd0vayv1c-python3.14-sphinx-toolbox-4.3.1-dist \
  /nix/store/d3jfnxziq11miwzqbajr8k76gl3np07m-python3.13-apeye-1.4.1 \
  /nix/store/2zimzjwn0zpq0n96klvz0jsp0fj5igfd-python3.14-coincidence-0.6.6 \
  /nix/store/mzi0qazbq5bbb601dnwgy3r13r7pdx8l-glasgow-0-unstable-2025-07-25-dist \
  /nix/store/jcm6f5j5pv1pg8d3dka4n3r155vb1vwh-python3.13-whey-pth-0.0.6-dist \
  /nix/store/38yr4ggy9kwsgzvy76fwwv6x2al5pda9-python3.14-whey-pth-0.0.6 \
  /nix/store/v8whqk8apx3569h3w68250v6yniphy7q-python3.14-whey-pth-0.0.6-dist \
  /nix/store/hn56qi8djndkpjwwn2mn25ipndlxsmps-python3.13-shippinglabel-2.3.0-dist \
  /nix/store/s7mamwnp96f3zx48jqzdlrj0bfv5xj0g-python3.13-coincidence-0.6.6 \
  /nix/store/zwgwdks6yavx1sxs975938ykgcs8kd62-python3.13-whey-0.1.1 \
  /nix/store/2pac6j8hrizfbgn40fdbf47h7qw0d2qg-python3.14-dict2css-0.6.0-dist \
  /nix/store/xy8ryfc28pc7gfjys212cllk7fasha1p-python3.13-dict2css-0.6.0-dist \
  /nix/store/6q37ljx176cbls8va45l5dsbx125hcwv-python3.13-apeye-1.4.1-dist \
  /nix/store/11qfrx1jrsjrdbfww3xks2hdf4l4kcx0-python3.14-consolekit-1.13.0 \
  /nix/store/a1wx4hf1p0whkjl3j70rzwnmpb5kb4mi-python3.13-dom-toml-2.3.0-dist \
  /nix/store/1psjxm2f4zvakc8218ay6byx4ln3jhil-python3.14-dict2css-0.6.0 \
  /nix/store/zx2cfr6h5zn063qppvyg09ss5y8lzgwv-python3.13-apeye-core-1.1.5 \
  /nix/store/61wslkgh6z56izri9mk0yd0jnvbais6c-python3.14-dom-toml-2.3.0-dist \
  /nix/store/8w8y36i224vzj7qbmg72vcc3451rsvjl-python3.14-shippinglabel-2.3.0-dist \
  /nix/store/7jbigb1fyijgsrrypdjp6njmnck0p5qr-python3.14-dist-meta-0.9.0-dist \
  /nix/store/44nk553p34l84azqn2ypnw0b2wmnzycj-python3.14-apeye-core-1.1.5-dist \
  /nix/store/ii60k81zrknzybm15fas0z6gqxb3nlk3-python3.13-dist-meta-0.9.0-dist \
  /nix/store/b4iwkl70chw3gwwcrml4bfvgc3p5dhry-glasgow-0-unstable-2025-07-25 \
  /nix/store/1mb43k8iipc1zbjf9hipn3z45k4lip0w-python3.13-sphinx-toolbox-4.3.1-dist \
  /nix/store/ipfnmkr2lq1lvksgkmzbd14x84kmsdi5-python3.13-whey-pth-0.0.6 \
  /nix/store/q61rr68gyzqm7xnb43l17w7v6ch6gkxd-python3.14-domdf-python-tools-3.11.0-dist \
  /nix/store/wvhfb0pvb7y0dvg3kr0lc6jqrgb18aim-python3.13-domdf-python-tools-3.11.0 \
  /nix/store/4v0avj53p2iqdnzch478051l2mayc404-python3.14-pyproject-parser-0.14.0 \
  /nix/store/3hs6q2md40aj85pj9bclfhxmvqnlmy9m-python3.13-coincidence-0.6.6-dist \
  /nix/store/2n1qigxl5wxqa12nnqi8yi626r0vnb96-python3.13-sphinx-toolbox-4.3.1 \
  /nix/store/r74kv9cph9innb9plpx6vqc74wbkd55b-python3.14-whey-0.1.1-dist \
  /nix/store/632ci23nvwzws7zb7v6db7jkgh2c5jyc-python3.14-dist-meta-0.9.0 \
  /nix/store/svqh30lvyd7l2zbryyrqwqmsnp4mxdzf-python3.14-sdjson-0.5.0-dist \
  /nix/store/wibx0l372ay482xyl9zswd2ss46mpivh-python3.13-dom-toml-2.3.0 \
  /nix/store/i95f5d514jvsygz7ldyvw1g568qw9x0i-python3.13-apeye-core-1.1.5-dist \
  /nix/store/pfy4mda80j44gm7av2nv1i5gccgw2c5a-python3.13-pyproject-parser-0.14.0-dist \
  /nix/store/qfmj28l404bg9zbhlbdp3fg489ah4abs-python3.14-apeye-1.4.1 \
  /nix/store/kfdyvj46jba7qz2by1x3x1c5wik4lasa-python3.14-domdf-python-tools-3.11.0 \
  /nix/store/q1mr3d4j3ia49z21wfhmxsjy8agkvzr1-python3.14-enum-tools-0.13.0 \
  /nix/store/ifp3jqjll8wdrg4pfri0csmbr4rpksxd-python3.14-sphinx-toolbox-4.3.1 \
  /nix/store/clbkhzg3i8gbsl3497xsxyfnnh89xww7-python3.13-sphinx-jinja2-compat-0.4.1-dist \
  /nix/store/m9payc2n1m064ijrcl8v0n1g2gxzw5zn-python3.14-shippinglabel-2.3.0 \
  /nix/store/bb1521hgqh474gmhmpjf553g0zk3aia1-python3.13-pyproject-parser-0.14.0 \
  /nix/store/rgx1cwna2h2mggqk6a0d7vdw11m4jykq-python3.13-shippinglabel-2.3.0 \
  /nix/store/fbz84rs8pg7mi90p5yq1aa255biipdvp-python3.13-dict2css-0.6.0 \
  /nix/store/2xy9kwjl6djz7y3snship24lrpwdszzb-python3.14-enum-tools-0.13.0-dist \
  /nix/store/192hv517m8agib59ryz858dqjqg8ai2r-python3.13-sphinx-jinja2-compat-0.4.1 \
  /nix/store/5c92ibr4wvldnzylpfadci67qylzq0ky-python3.13-whey-0.1.1-dist \
  /nix/store/hh3frawa08pd5ajl4lnxi27nf6dw8mps-python3.13-consolekit-1.13.0 \
  /nix/store/11r928l4cxgipmw2j2zsv7bvrb3yckxb-python3.13-dist-meta-0.9.0 \
  /nix/store/jx6xd94qajrd42yr0ahpjz1wf8by1fl4-python3.13-domdf-python-tools-3.11.0-dist \
  /nix/store/bz94pksmj3skgs7czhdvnnlrjy59g16q-python3.14-apeye-core-1.1.5 \
  /nix/store/vw9q72ghv21i5qnla7i3v8xqip5fgbkn-python3.13-sdjson-0.5.0-dist \
  /nix/store/d2qrcm2q9pflh30igcgn01m32x19im4y-python3.14-whey-0.1.1 \
  /nix/store/cfrmyzq6jlcj2nxp54b7pb1dwnzllz9k-python3.14-consolekit-1.13.0-dist \
  /nix/store/phh26jzqqwsg5c57f8wlgd8n372yx82g-python3.14-apeye-1.4.1-dist \
  /nix/store/04604mbd41qsd6my0zwsfv4fccfqpfx9-python3.14-pyproject-parser-0.14.0-dist \
  /nix/store/zw69lp0rcbl2iswb4ii55kagxdc6ilks-python3.14-coincidence-0.6.6-dist
```
---
### `x86_64-linux`

  :white_check_mark: 33 packages built:

- python313Packages.apeye-core
- python313Packages.apeye
- python313Packages.consolekit
- python313Packages.coincidence
- python313Packages.dist-meta
- python313Packages.dom-toml
- python313Packages.domdf-python-tools
- python313Packages.enum-tools
- python313Packages.pyproject-parser
- python313Packages.sdjson
- python313Packages.shippinglabel
- python313Packages.sphinx-jinja2-compat
- python313Packages.dict2css
- python313Packages.whey
- python313Packages.whey-pth
- python314Packages.apeye
- python314Packages.apeye-core
- python314Packages.coincidence
- python314Packages.consolekit
- python314Packages.dict2css
- python314Packages.dist-meta
- python314Packages.dom-toml
- python314Packages.domdf-python-tools
- python314Packages.enum-tools
- python314Packages.pyproject-parser
- python314Packages.sdjson
- python314Packages.shippinglabel
- python314Packages.sphinx-jinja2-compat
- python313Packages.sphinx-toolbox
- python314Packages.whey
- python314Packages.whey-pth
- python314Packages.sphinx-toolbox
- glasgow

---
### `aarch64-linux`

  :white_check_mark: 33 packages built:

- python313Packages.apeye-core
- python313Packages.apeye
- python313Packages.consolekit
- python313Packages.coincidence
- python313Packages.dist-meta
- python313Packages.dom-toml
- python313Packages.domdf-python-tools
- python313Packages.dict2css
- python313Packages.pyproject-parser
- python313Packages.sdjson
- python313Packages.shippinglabel
- python313Packages.enum-tools
- python313Packages.sphinx-jinja2-compat
- python313Packages.whey
- python313Packages.whey-pth
- python314Packages.apeye
- python314Packages.apeye-core
- python314Packages.coincidence
- python314Packages.consolekit
- python314Packages.dict2css
- python314Packages.dist-meta
- python314Packages.dom-toml
- python314Packages.domdf-python-tools
- python314Packages.enum-tools
- python314Packages.pyproject-parser
- python314Packages.sdjson
- python314Packages.shippinglabel
- python314Packages.sphinx-jinja2-compat
- python313Packages.sphinx-toolbox
- python314Packages.whey
- python314Packages.whey-pth
- python314Packages.sphinx-toolbox
- glasgow

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 33 packages built:

- glasgow
- python313Packages.apeye
- python313Packages.apeye-core
- python313Packages.coincidence
- python313Packages.consolekit
- python313Packages.dict2css
- python313Packages.dist-meta
- python313Packages.dom-toml
- python313Packages.domdf-python-tools
- python313Packages.enum-tools
- python313Packages.pyproject-parser
- python313Packages.sdjson
- python313Packages.shippinglabel
- python313Packages.sphinx-jinja2-compat
- python313Packages.sphinx-toolbox
- python313Packages.whey
- python313Packages.whey-pth
- python314Packages.apeye
- python314Packages.apeye-core
- python314Packages.coincidence
- python314Packages.consolekit
- python314Packages.dict2css
- python314Packages.dist-meta
- python314Packages.dom-toml
- python314Packages.domdf-python-tools
- python314Packages.enum-tools
- python314Packages.pyproject-parser
- python314Packages.sdjson
- python314Packages.shippinglabel
- python314Packages.sphinx-jinja2-compat
- python314Packages.sphinx-toolbox
- python314Packages.whey
- python314Packages.whey-pth
