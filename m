From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Updating to latest unstable causes git-annex, yesod (+deps) and some others to build from source
Date: Tue, 14 Jun 2016 18:20:01 +0000
Message-ID: <16210.c225970223@nixpkgs.nixlore.dev>
In-Reply-To: <16210@nixpkgs.nixlore.dev>
References: <16210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16210#issuecomment-225970223
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my notebook it will be built, though (at c3d5a0a7df17a0f9735d7c7196fbb2f029fbd81e):

```
building the system configuration...
these derivations will be built:
  /nix/store/14iaz3f9b5afzcy6yfq4ia4mqpm0bxhv-xml-conduit-1.3.5.drv
  /nix/store/dzsiyiw1rwy7vm0d1kn76safsjli6nrj-vimplugin-vim-dispatch.drv
  /nix/store/pzivy47y7ir6brngy97395w7a69xr0vv-vimrc.drv
  /nix/store/mc9dlx2vynmkpcjdkg8g66g1ay880man-neovim-0.1.4-configured.drv
  /nix/store/cjhsxqwsirzg3b09dhrjhl059svac0hv-cryptonite-0.15.drv
  /nix/store/dsbmd4g1796fi59lmpkrl7z5ys7as16s-x509-1.6.3.drv
  /nix/store/gkw2xz0gnjzkk90qs15rjas3zm9d1zkw-x509-store-1.6.1.drv
  /nix/store/qxwp4q42pw5a5igm6fcd0hxrcrf40m8r-x509-system-1.6.3.drv
  /nix/store/shw6ig7h48lammib2ma0fdlyclcbzagr-x509-validation-1.6.3.drv
  /nix/store/wx0ycshka4jb1a2ixij0pmcvdf7aws3x-tls-1.3.8.drv
  /nix/store/ckp7qfsghhxgrc58h1l5r7sjbx7m5bac-connection-0.2.5.drv
  /nix/store/z5av8j0zpmh3hzkrn7yc5z0ib43xb602-http-client-tls-0.2.4.drv
  /nix/store/1mzbdc3g5v8cgv7nn0m0hlki6pz8c96k-http-conduit-2.1.10.1.drv
  /nix/store/r2psscyjbfclsrfkdb843ffpn2a58pbg-wai-logger-2.2.7.drv
  /nix/store/2c4nhvhq98bxl336sdhxcdpd185ycwzy-wai-extra-3.0.15.1.drv
  /nix/store/2n768bwjhxrgcgy2isdn1vyffnswckhn-shakespeare-2.0.8.2.drv
  /nix/store/ba031777vdwks780imjqf5bdp1c5q7hq-warp-3.2.6.drv
  /nix/store/3831n83vbpi4mq9ha8g3smlpr62j0wp6-yesod-core-1.4.20.2.drv
  /nix/store/s54xmanj9qjk0svk6rlhzy7yafjdc78f-persistent-template-2.1.8.1.drv
  /nix/store/p64k9f2kkdp4fjvla1jq5gpbq49zd6h9-persistent-sqlite-2.2.1.drv
  /nix/store/7xch2p1vih0zkz70qyqa8pqbbhywsf0a-yesod-persistent-1.4.0.5.drv
  /nix/store/wfylag2pv80z92bw3f2z05hr2kyhgw85-xss-sanitize-0.3.5.7.drv
  /nix/store/69iasyg7y1qh3sqxc86vir6da9giczdy-yesod-form-1.4.7.1.drv
  /nix/store/8is409ny4lzsi54v397krw8qwwhm0gg5-esqueleto-2.4.3.drv
  /nix/store/5rra483rhhz4f3xj9kqanh2yh9rr1xnp-cryptohash-0.11.9.drv
  /nix/store/d4q520c1gwwq42j7l3n2hgvjisvhbl8v-tagstream-conduit-0.5.5.3.drv
  /nix/store/6prmxxvqw30wggx9j8yyn7g2rmrafrw7-authenticate-1.3.3.1.drv
  /nix/store/2nphq5yrmn7q2s49by8w6xbpirk315ld-yesod-auth-1.4.13.2.drv
  /nix/store/clpscvd4c0xxka1jzmq9sq90cn1n3ban-yaml-0.8.17.1.drv
  /nix/store/94df4v46wjdj0spvngdvn5w6wn525im4-yesod-1.4.3.drv
  /nix/store/y7hypw6i7dw20w1bngz04r9qnrfk8xmg-xml-hamlet-0.4.0.11.drv
  /nix/store/axhvcz6mhzi7nhg5yyj10lsad79w9rxp-DAV-1.2.drv
  /nix/store/hkizbl8w7z8sm5lzx9m5cw0njlhcpcxf-yesod-default-1.2.0.drv
  /nix/store/ih71z6xdskjh5vbifzabdmflcr9r1wd6-uuid-1.3.12.drv
  /nix/store/jjbs5wmzm1lwllp5xdr7vzbxwi23nclm-warp-tls-3.2.1.drv
  /nix/store/v0vdi3khs514z2m385mxhpclxrj4h00c-html-conduit-1.2.1.drv
  /nix/store/hzm7jdjq1310p5hqyig826a7f7sb2cdk-yesod-test-1.5.1.1.drv
  /nix/store/i6nzqgfhbl6hmxcb48rhm97r2zbw647j-wai-app-static-3.1.5.drv
  /nix/store/rl12j2xlmkh452cmkr8xjbaprmqlslqb-cryptohash-conduit-0.1.1.drv
  /nix/store/v1wbwlb32ynrmqs35g947b9vnhxp46w3-yesod-static-1.5.0.3.drv
  /nix/store/y47fi79j98k477qhd86ynw1wd5z54shq-aws-0.13.2.drv
  /nix/store/wxz1plasnr0nl1r03c8xfhg3m5ki9h3i-git-annex-6.20160527.drv
  /nix/store/c9kk0iaqa4w8gjd7s6jix0nnpc2q07j1-system-path.drv
  /nix/store/1bnjmzrykvwk11d8cj3ij4mzd671wdhj-unit-polkit.service.drv
  /nix/store/1j1484vm0zn6k4vmjwaackmpd87y9c3m-dbus-conf.drv
  /nix/store/bg87fz0zj4cchvl4zfq9x3b3f4s69zkl-unit-dbus.service.drv
  /nix/store/wiar0ckdha8n0w2j7j58hga25d2xn936-system-units.drv
  /nix/store/lwfap6d5880qf7l28lhc3jhj2ixi28m6-etc.drv
  /nix/store/yy8w3abahw152996551f64qps2dx1y69-nixos-system-yuu-16.09pre85228.c3d5a0a.drv
```

Yes, I agree that the title is misleading. Will change.
