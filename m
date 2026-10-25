From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bracex: 3.2.2 -> 3.4
Date: Sun, 25 Oct 2026 04:52:51 +0000
Message-ID: <538875.c6393632704@nixpkgs.nixlore.dev>
In-Reply-To: <538875@nixpkgs.nixlore.dev>
References: <538875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538875#issuecomment-6393632704
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025045251.KIS98bPAfdGqKfVEFAgVP1xEkFqTImbMtgOmxMCJwkI@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 538875`
Commit: [`040679da3d13dd9d19475da269c558652fcc7924`](https://github.com/NixOS/nixpkgs/commit/040679da3d13dd9d19475da269c558652fcc7924) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/040679da3d13dd9d19475da269c558652fcc7924..pull/538875/head))
Merge: [`5bbcc1d5c51bbcf138db6f5f5c12bbb02c98803e`](https://github.com/NixOS/nixpkgs/commit/5bbcc1d5c51bbcf138db6f5f5c12bbb02c98803e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40157126709/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gazazw6158navqadcjqbjld1980sbxz4-git-of-theseus-0.2.0 \
  /nix/store/xygbpf2yq1w17416f8wjq1s9w7kfzcwg-python3.14-pyspelling-2.12.1-dist \
  /nix/store/m9ayls04fbjba1h33xmypnr34gim3r2a-python3.13-mkdocs-awesome-nav-3.3.0 \
  /nix/store/aq8cd32l7jdjhy8shivb6g3kac96h74q-python3.14-mkdocs-include-markdown-plugin-7.3.0 \
  /nix/store/z2dzbq4iq90w8z2rmjzy092a34xnfz26-python3.13-wcmatch-10.2.1 \
  /nix/store/flnvyk967dv16km4140gj5gwhh6zvvs3-incus-lts-7.0.2-agent_loader \
  /nix/store/n2pfs4h3k14ma0npnm6jxm86h4aaxaid-python3.13-sqlalchemy-adapter-1.9.0-dist \
  /nix/store/h1yw1wc96xdvikx05vsqnxrwiiiy1vvx-python3.13-mkdocs-include-markdown-plugin-7.3.0-dist \
  /nix/store/jbvdcxbbjvp8z4fds8lxx76rpljkl6cl-yatto-1.4.0 \
  /nix/store/szxdrj2mv7dzbdvxwg0i7lmlww941jmj-python3.14-molecule-26.8.0-dist \
  /nix/store/9jbwz8a6j3sdyahl3g2dh67r7161fxkp-python3.13-wcmatch-10.2.1-dist \
  /nix/store/d6hy16gipfy8yqd68icbfmby767425l5-python3.13-pycasbin-2.8.0 \
  /nix/store/awdzjw4r6d6ng4ql75gj2szdchb8iqw9-python3.13-sqlalchemy-adapter-1.9.0 \
  /nix/store/gs71n8f73654wa2w5mv4g09g17xmcm4y-python3.13-molecule-26.8.0-dist \
  /nix/store/7nzz5nfmiddzh9fvs0snim6wkr3xq396-scap-security-guide-0.1.82 \
  /nix/store/4ns7b3f9jfy0khsnaxib4hq0zd9g1dqi-jj-vine-0.5.4 \
  /nix/store/224dzyq2vfhw2amm3imwnpkhqnmihgxd-annot-0.19.0 \
  /nix/store/56lmh1pw5g0xr31wcx8qm2zmzb5z7lz1-python3.14-wcmatch-10.2.1 \
  /nix/store/7ayd0d3l0w860yc18c8yw757l8ackbxq-python3.13-mkdocs-awesome-nav-3.3.0-dist \
  /nix/store/vl5925kd65a3rnky7kifayw9px0za1mv-ansible-navigator-26.9.0-dist \
  /nix/store/26cw0c4pgj3a4dy0xhd0wxnvf01kigyn-python3.13-mkdocs-include-markdown-plugin-7.3.0 \
  /nix/store/lvqwh5187jnry9kpflfv6wblsmalcj0g-incus-7.5.1-agent_loader \
  /nix/store/krfppssqjvx7pnd41pzd1433bdi30bj8-incus-lts-7.0.2 \
  /nix/store/lfihlkwkn6yymy55lxksga73r11mg11m-incus-lts-7.0.2-doc \
  /nix/store/hk7pc6vvcg80li1k7la0ncis33mfx9hg-python3.14-molecule-26.8.0 \
  /nix/store/2wc0pwrldpabjzmyczcpjnsahs3cwyp0-python3.13-bracex-3.2 \
  /nix/store/8q7bx00zn7q1m048hiqr2nm0ld6y9iqm-python3.13-pycasbin-2.8.0-dist \
  /nix/store/i7j4i8x4dz6whk7x2mhqdgr964snnd4y-mergiraf-0.20.0 \
  /nix/store/b3x17rw2npcz7c4fg7bx0qjj8mxw0vb1-python3.14-wcmatch-10.2.1-dist \
  /nix/store/33p88mj9bbcq61hb9cyf7khpjk5iy06g-python3.14-mkdocs-include-markdown-plugin-7.3.0-dist \
  /nix/store/by8a2qbxhbdy3vbwl83gmbar5i4nijqp-ansible-lint-25.8.2 \
  /nix/store/0722a2gcsjhpspkyf2s64s8dm5rhr0q9-vimplugin-kenjutu-nvim-0.2.4 \
  /nix/store/d5mm52s0wdasasgd02qkx1gqkkkpga61-python3.14-bracex-3.2 \
  /nix/store/l9sskjdwan4jlhb3rs1cd8xjwhd3zwbp-python3.13-bracex-3.2-dist \
  /nix/store/s7igbqrzrrvi9c75v7dx8sdlk3ryhp4i-python3.13-pyspelling-2.12.1-dist \
  /nix/store/n4zrcyw5y9cg9xfv5slxqbljmpap36ch-incus-7.5.1 \
  /nix/store/8a0p10j7182lvxabzik0llfwj6m2ia0p-python3.14-molecule-26.8.0 \
  /nix/store/b9msszfvc5kdp1hj22m06q75h63wsl0z-python3.14-mkdocs-awesome-nav-3.3.0-dist \
  /nix/store/nj14s8pxpllwcl9lawpmwx2564046gls-python3.14-pyspelling-2.12.1 \
  /nix/store/s8q7ncp409sljfpjlapia3366i9bwwls-incus-7.5.1-doc \
  /nix/store/xh6p49rbwpnqp5halv1bayfxyl3igxd0-blazingjj-0.8.0 \
  /nix/store/0hy9zkz9mm1k7y2fjm7bwpym1kmwj421-jujutsu-0.46.0-doc \
  /nix/store/fc8jsjxajb3pl8r8cjsy6817ikpdaf5j-lazyjj-0.6.1 \
  /nix/store/63k9lr6vlvcgw2qwb8smw19fixj7wqbi-ansible-lint-25.8.2-dist \
  /nix/store/sd8d0hcl7lq5qkz6r8x47plhcdy5lcjr-python3.14-mkdocs-awesome-nav-3.3.0 \
  /nix/store/yivc2dhy5i08mx6991dgnfsdrs0b2hd7-python3.13-pyspelling-2.12.1 \
  /nix/store/xwvp2i2avc8nd1asvsppyvg0am8xszdh-git-of-theseus-0.2.0-dist \
  /nix/store/pmgy4k2m9zdf2pissfi98hqzcqc2zg3q-python3.14-molecule-26.8.0-dist \
  /nix/store/4d67rq2jkr9mg2s07lp77inhfq77wqhr-jj-fzf-0.38.0 \
  /nix/store/6w7dwcwpvy0rhzjr9gcixvgwll5f4pnn-ctags-lsp-0.11.0 \
  /nix/store/xx12vgi4d6izk1828cxvw1i4f8iy5b8g-python3.14-bracex-3.2-dist \
  /nix/store/77a59cw7x68flwfmxydsyx59vpdnbzcc-ansible-navigator-26.9.0 \
  /nix/store/2dxv1qw0pc83mw94h09gigz79ck6wxlm-jujutsu-0.46.0 \
  /nix/store/hybf66xhi5ci5qy2n3vk1isjscn08jwi-python3.13-molecule-26.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g1qns1vg30dni3l8xkcqlyj602859rfh-incus-lts-7.0.2 \
  /nix/store/ig862qxrhcda39fj61wgnld2az0y05fn-incus-lts-7.0.2-doc \
  /nix/store/drqhdvm7rsc4spxm7igs4kk5gmb63f1d-jj-vine-0.5.4 \
  /nix/store/9l3b59sgqjw6fj8v54ry2g7jh8czgd0g-python3.14-mkdocs-awesome-nav-3.3.0 \
  /nix/store/5a5bzrzxf78dmibvxd1n5jg860bfr6z1-scap-security-guide-0.1.82 \
  /nix/store/rf0bisp9ci7kxhz1bpxy8vw682cwm22b-python3.14-mkdocs-awesome-nav-3.3.0-dist \
  /nix/store/nffd58vyv81xb8kga89sjk3ars2f04ji-ansible-navigator-26.9.0-dist \
  /nix/store/7zq1v48745zr2pk93y393dkavipwshys-vimplugin-kenjutu-nvim-0.2.4 \
  /nix/store/cyryxb1i4hxbk1b174l0afsjv5df2pj9-python3.13-pycasbin-2.8.0 \
  /nix/store/vx9bphj0lz7d2qlyz01snywc157zkm4d-incus-7.5.1-agent_loader \
  /nix/store/3gfqkggl86kz97p614iz4c5j28n4y4jp-python3.13-pyspelling-2.12.1 \
  /nix/store/h6cxhwj2i3qdnmf1rrff5iclkcd9qkdd-python3.13-pyspelling-2.12.1-dist \
  /nix/store/3n4hpvx4j8k0ll33761sdi8bm9dk8pry-python3.14-pycasbin-2.8.0 \
  /nix/store/2qjcijd3z2ziy2b131fz9m2lxj2v49nq-blazingjj-0.8.0 \
  /nix/store/nblbyh1sr0gqw4ndgx5mns8rh2k1mhx8-yatto-1.4.0 \
  /nix/store/8jfaz5h4r1snbwgcc3ha4zfb1vzxr4yh-python3.14-wcmatch-10.2.1 \
  /nix/store/81mqivapr8x2r8xvig5374qj7lcn898k-python3.13-mkdocs-awesome-nav-3.3.0-dist \
  /nix/store/7ch24c6gdv8sv18dqyij2a4ad1fwgj27-python3.14-wcmatch-10.2.1-dist \
  /nix/store/pbjx6avh2f174qbhfxh8za8jsizlx99c-python3.14-pyspelling-2.12.1 \
  /nix/store/bjvf31y1qvs4nx5fhq211rd3i37m5cw3-python3.13-sqlalchemy-adapter-1.9.0-dist \
  /nix/store/9jhv42m94kx67y95qqdkmc7687x0ijdd-python3.14-molecule-26.8.0-dist \
  /nix/store/kcqyb81wckyp2pdw07q5rqvangy360s3-python3.14-pycasbin-2.8.0-dist \
  /nix/store/17sqx7wqywkx61p30r2w9kwbf5ldmbw8-python3.14-molecule-26.8.0-dist \
  /nix/store/35s9cb47jrhf4y9dqs1fp96dbzax46dc-incus-7.5.1-doc \
  /nix/store/drbbdvx21g42q49n3ss9y4886vvcyv2n-python3.14-molecule-26.8.0 \
  /nix/store/b6fwqc6s9vz4n4vabvp9cixwydy3h322-ansible-navigator-26.9.0 \
  /nix/store/q2bisrqc16b9kbj9rcdh7hb7y30mzf9a-python3.14-pyspelling-2.12.1-dist \
  /nix/store/b9n1dgskygigzvgir9i066srykhikrww-python3.13-pycasbin-2.8.0-dist \
  /nix/store/yi8229h12sv5vl0sfcm6gijrp47rm5bj-mergiraf-0.20.0 \
  /nix/store/i767xyi85akrzzp59kn11mq4g7vm6g0x-python3.13-sqlalchemy-adapter-1.9.0 \
  /nix/store/03jph8gnc5r1h5h89vnhjx8j1gdzvsgp-python3.14-bracex-3.2 \
  /nix/store/7vx80xjr5wdkvclddarawj3483l2nrlz-jj-fzf-0.38.0 \
  /nix/store/3iam0qjw1b7i1cap2cphdnj4kj740hx8-skypilot-0.12.0 \
  /nix/store/47qnbz5fglpsr4d84j2p1yg511kp0r67-git-of-theseus-0.2.0-dist \
  /nix/store/kl4wvw29b3jys9frbd6p6s9bkhwbbkig-python3.14-mkdocs-include-markdown-plugin-7.3.0-dist \
  /nix/store/7qlnpm0b273vbgkjarqf83bci70sc4f8-incus-lts-7.0.2-agent_loader \
  /nix/store/jrv3xiv2pbgkwpvfy3gr12dn46hfl4lm-python3.13-molecule-26.8.0-dist \
  /nix/store/y3qqsdjrqdxcgswlh4ysw0gy9gqijb67-lazyjj-0.6.1 \
  /nix/store/87p9lynwpvp6sq4x3ym95vnhan9x98nn-ansible-lint-25.8.2-dist \
  /nix/store/c6ap7p4dqag4y5hrl36as94md0bqadr0-python3.13-molecule-26.8.0 \
  /nix/store/r79svbiprymsc9c0r55nayggr5lc60ir-skypilot-0.12.0-dist \
  /nix/store/qwsfvxcyzkh9f7avwb6wn21xlivagwgi-python3.13-bracex-3.2-dist \
  /nix/store/6535gwjs2qrmq6xvjj2hg1j9ph3k9yyd-python3.14-bracex-3.2-dist \
  /nix/store/qgxgmnfhczx5z98k6zlwy2xg6bp6kjl8-python3.14-sqlalchemy-adapter-1.9.0 \
  /nix/store/836h9649fi6hr7x2zhwjb1vvkpagmrpf-incus-7.5.1 \
  /nix/store/yl0bgrddqj0hbccs50nhqxxd72w00i71-python3.13-wcmatch-10.2.1-dist \
  /nix/store/jw0jxp8rbxvf6s7ibqmwi3a907iznzjk-git-of-theseus-0.2.0 \
  /nix/store/cw77drwqag6ylz2s3rq2hjwkd5xqcm4g-ansible-lint-25.8.2 \
  /nix/store/izrqy5varn8aa1x7zhwlb8szjabx0kni-python3.14-sqlalchemy-adapter-1.9.0-dist \
  /nix/store/maxmjx59vrh9867gx5v9a1jjjkwva6mg-python3.13-mkdocs-awesome-nav-3.3.0 \
  /nix/store/xw45djs5a25ay77zzpib3kdqyl06rcha-python3.14-mkdocs-include-markdown-plugin-7.3.0 \
  /nix/store/1wwk9lzh7v8df60418dvzd1f2xkb52g2-annot-0.19.0 \
  /nix/store/7idqkx93bb1m0gmq3qhwm8zny2ranp0g-python3.13-mkdocs-include-markdown-plugin-7.3.0-dist \
  /nix/store/s8spqqbdw2g676cknbwwwz1130z1p0d9-jujutsu-0.46.0-doc \
  /nix/store/zfwmhqw3kvq3nycqwqv341ii4kb45khl-python3.14-molecule-26.8.0 \
  /nix/store/fkvn4x3r7hjfz6l3mhd69qsb5y61x42d-jujutsu-0.46.0 \
  /nix/store/23h0l0pn91s90ra47yarrmra48nz5kkg-ctags-lsp-0.11.0 \
  /nix/store/fimliky95a81vg4wffbh1z2aad4jg9lz-python3.13-bracex-3.2 \
  /nix/store/pl16ipk3dd1sisbbk1lzfvy53qbykl6g-python3.13-mkdocs-include-markdown-plugin-7.3.0 \
  /nix/store/h4jqpl9qi9j2g9b7l6wzhdikdmz7dk2x-python3.13-wcmatch-10.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rfrz88knrp55h4378sfln3f0di1fx3nl-python3.14-molecule-26.8.0 \
  /nix/store/msz9bsknj55q0n2bq2805diwy8nkl2ka-python3.14-pyspelling-2.12.1 \
  /nix/store/p6ndydwh0c519girln1zimfmnk4nv378-python3.14-sqlalchemy-adapter-1.9.0-dist \
  /nix/store/lwc76ip56pjw08m0qqbh8l2yqma1rmqr-python3.14-bracex-3.2 \
  /nix/store/lrnxlm5irfc38r47x00cfc07aip42v57-python3.13-pyspelling-2.12.1-dist \
  /nix/store/p6fhqysql2lf2jqqxgw04i0p0xhs6z25-python3.13-wcmatch-10.2.1-dist \
  /nix/store/jvs31x3s2f41wm7dh06jmryk45vzpmrd-python3.13-bracex-3.2-dist \
  /nix/store/z139841g17smfmgx46wv991aiq1h1mv4-git-of-theseus-0.2.0 \
  /nix/store/wbvx0lmmi96lph6238p607njviyy2pf0-python3.13-bracex-3.2 \
  /nix/store/pdg23jrflxi3r6vjj00amnainb63p6v9-ansible-lint-25.8.2 \
  /nix/store/fs2lmr1qhjj0qjxq7c3b280z4s4jmpyl-python3.13-sqlalchemy-adapter-1.9.0-dist \
  /nix/store/yvylxih8z8p11qcgbjbsv2dlv7dzfd96-python3.14-molecule-26.8.0-dist \
  /nix/store/kh6znv5qzx3g3q3c3va665cr6ks3f02l-python3.14-molecule-26.8.0-dist \
  /nix/store/zf56lzni3bn8is1kkr18ci6gyn87kry3-python3.13-pycasbin-2.8.0-dist \
  /nix/store/nirlybsfd4vdgjisdi8hyq7ypbg54832-python3.13-molecule-26.8.0-dist \
  /nix/store/qgp3vrpq2mybrzlsv884x4gvcx42wb9d-python3.14-pycasbin-2.8.0-dist \
  /nix/store/3h88bcs539afqdav5fspwy55ad4qq86c-python3.13-pycasbin-2.8.0 \
  /nix/store/sg6wd40a32yhb4jqx4nmjz06kw0hxn0s-python3.14-bracex-3.2-dist \
  /nix/store/m1jc96ndcd00l2pf62m7c69ar6hxx0c2-ansible-navigator-26.9.0 \
  /nix/store/8x0rfr20lj3ryak70rhm1f07pxbzrpkn-python3.14-mkdocs-include-markdown-plugin-7.3.0 \
  /nix/store/9c8gcf77k4k3k6cncflmv9ral2ixdci6-python3.13-mkdocs-awesome-nav-3.3.0-dist \
  /nix/store/d9j2xdxpamdmh7761859rrzpj5257fkx-python3.14-molecule-26.8.0 \
  /nix/store/rjwpg7ggnnqw5nzdl94bh8rj42s1d51c-git-of-theseus-0.2.0-dist \
  /nix/store/qrb9715s171l1ixbx550ckpl1qyl7r6n-python3.14-sqlalchemy-adapter-1.9.0 \
  /nix/store/m5xynqmnk0jxslsr00jgx72qwbajhx4p-python3.13-mkdocs-awesome-nav-3.3.0 \
  /nix/store/53s0lf6nhzxapxrbnrzipmr3ag24phyy-python3.14-wcmatch-10.2.1 \
  /nix/store/yg9j4w493j1l2pzjj2azb5w2s749fqbl-python3.13-mkdocs-include-markdown-plugin-7.3.0-dist \
  /nix/store/ibxslpdvn441x3pb9jwylcky08bsg1f9-python3.13-molecule-26.8.0 \
  /nix/store/0pswq4v3vl5f66xbbka3rvhbfw5w3ada-python3.14-mkdocs-awesome-nav-3.3.0 \
  /nix/store/ik9zbs7fw5fmy5hm9fzban31mbs8gl36-python3.13-sqlalchemy-adapter-1.9.0 \
  /nix/store/njbfdgvj5ajp062pinys03xl742kck28-python3.13-pyspelling-2.12.1 \
  /nix/store/0px3znga868qsa0r1qfd3sgdybgn4giv-python3.14-mkdocs-awesome-nav-3.3.0-dist \
  /nix/store/phajdc8ha3ilbf7lagfrkp0f25b3bc0j-python3.13-mkdocs-include-markdown-plugin-7.3.0 \
  /nix/store/9s5m13h94fykdkmbj0qsh5bnylkjiq1r-python3.14-pycasbin-2.8.0 \
  /nix/store/kvk9z4s48yvyr0745fpj1rym9mzsd8kz-python3.14-pyspelling-2.12.1-dist \
  /nix/store/rwnba7f4a1vf3v8mwx5n1gm8bhi43h1w-ansible-lint-25.8.2-dist \
  /nix/store/60jbdkmklbwvwi2xwf1n42hixgkwkvrc-python3.13-wcmatch-10.2.1 \
  /nix/store/78n96gvifl5kxc8d5l198mjd653ksxpz-python3.14-wcmatch-10.2.1-dist \
  /nix/store/rnikrm9dgyhhpsyy33w8dhq3lqi3lg34-python3.14-mkdocs-include-markdown-plugin-7.3.0-dist \
  /nix/store/5rv40166v2s0sajhmw4hl3blinca22yy-ansible-navigator-26.9.0-dist
```
---
### `x86_64-linux`

  :x: 21 packages failed to build:

- bump-my-version
- python313Packages.e2b
- python313Packages.e2b-code-interpreter
- python313Packages.bump-my-version
- python313Packages.semgrep
- python313Packages.libsast
- python314Packages.bump-my-version
- python314Packages.e2b
- python314Packages.e2b-code-interpreter
- python313Packages.whispers
- python314Packages.pycasbin
- python314Packages.semgrep
- python314Packages.sqlalchemy-adapter
- python314Packages.libsast
- route-detect
- python314Packages.whispers
- semgrep
- skypilot
- swaggerhole
- whispers
- mobsf

  :white_check_mark: 31 packages built:

- ansible-lint
- ansible-navigator
- ctags-lsp
- blazingjj
- git-of-theseus
- incus-lts
- jj-fzf
- jj-vine
- jujutsu
- lazyjj
- mergiraf
- incus
- molecule
- python313Packages.bracex
- annot
- python313Packages.mkdocs-awesome-nav
- python313Packages.mkdocs-include-markdown-plugin
- python313Packages.molecule
- python313Packages.pycasbin
- python313Packages.pyspelling
- python313Packages.sqlalchemy-adapter
- python313Packages.wcmatch
- python314Packages.bracex
- python314Packages.mkdocs-awesome-nav
- python314Packages.mkdocs-include-markdown-plugin
- python314Packages.molecule
- python314Packages.pyspelling
- python314Packages.wcmatch
- vimPlugins.kenjutu-nvim
- yatto
- scap-security-guide

---
### `aarch64-linux`

  :x: 18 packages failed to build:

- bump-my-version
- python313Packages.e2b
- python313Packages.e2b-code-interpreter
- python313Packages.bump-my-version
- python313Packages.semgrep
- python313Packages.libsast
- python314Packages.bump-my-version
- python314Packages.e2b
- python314Packages.e2b-code-interpreter
- python314Packages.libsast
- python314Packages.semgrep
- python313Packages.whispers
- python314Packages.whispers
- route-detect
- semgrep
- swaggerhole
- whispers
- mobsf

  :white_check_mark: 34 packages built:

- ansible-lint
- ansible-navigator
- ctags-lsp
- blazingjj
- incus
- incus-lts
- jj-fzf
- jj-vine
- jujutsu
- lazyjj
- mergiraf
- annot
- molecule
- git-of-theseus
- python313Packages.bracex
- python313Packages.mkdocs-awesome-nav
- python313Packages.mkdocs-include-markdown-plugin
- python313Packages.molecule
- python313Packages.pycasbin
- python313Packages.pyspelling
- python313Packages.sqlalchemy-adapter
- python313Packages.wcmatch
- python314Packages.bracex
- python314Packages.mkdocs-awesome-nav
- python314Packages.mkdocs-include-markdown-plugin
- python314Packages.molecule
- python314Packages.pycasbin
- python314Packages.pyspelling
- python314Packages.sqlalchemy-adapter
- python314Packages.wcmatch
- skypilot
- scap-security-guide
- yatto
- vimPlugins.kenjutu-nvim

---
### `aarch64-darwin` (sandbox = true)

  :x: 28 packages failed to build:

- annot
- blazingjj
- bump-my-version
- ctags-lsp
- jj-fzf
- jj-vine
- jujutsu
- lazyjj
- mergiraf
- python313Packages.bump-my-version
- python313Packages.e2b
- python313Packages.e2b-code-interpreter
- python313Packages.libsast
- python313Packages.semgrep
- python313Packages.whispers
- python314Packages.bump-my-version
- python314Packages.e2b
- python314Packages.e2b-code-interpreter
- python314Packages.libsast
- python314Packages.semgrep
- python314Packages.whispers
- route-detect
- semgrep
- skypilot
- swaggerhole
- vimPlugins.kenjutu-nvim
- whispers
- yatto

  :white_check_mark: 20 packages built:

- ansible-lint
- ansible-navigator
- git-of-theseus
- molecule
- python313Packages.bracex
- python313Packages.mkdocs-awesome-nav
- python313Packages.mkdocs-include-markdown-plugin
- python313Packages.molecule
- python313Packages.pycasbin
- python313Packages.pyspelling
- python313Packages.sqlalchemy-adapter
- python313Packages.wcmatch
- python314Packages.bracex
- python314Packages.mkdocs-awesome-nav
- python314Packages.mkdocs-include-markdown-plugin
- python314Packages.molecule
- python314Packages.pycasbin
- python314Packages.pyspelling
- python314Packages.sqlalchemy-adapter
- python314Packages.wcmatch
