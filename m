From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: don't restart user-runtime-dir@ on upgrades
Date: Fri, 28 Sep 2018 10:55:37 +0000
Message-ID: <47462.c425399793@nixpkgs.nixlore.dev>
In-Reply-To: <47462@nixpkgs.nixlore.dev>
References: <47462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47462#issuecomment-425399793
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47462&attempt_id=df60e8ae-c6a3-4a48-baa6-a259fd066817)

Attempted: systemd

Partial log (click to expand)
```
copying path '/nix/store/n6af8xvwb1smfvf1r3378mcvv68v4fwk-libnfnetlink-1.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/89416lzmg1jag9y78xybhjgfhnlqkka7-libnetfilter_conntrack-1.0.7' from 'https://cache.nixos.org'...
copying path '/nix/store/3vgw22dmhpzayw6dz5h0dw2g0qzsxggd-libnftnl-1.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/v37yclc493mhcnlljr6y1naxhafnan10-linux-pam-1.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/kngxn7wxz2jcmblnxdsgqr6hmyvn6mzd-iptables-1.6.2' from 'https://cache.nixos.org'...
copying path '/nix/store/69xbfqsasys5p1ysmgz5kc44n252lbrl-kbd-2.0.4' from 'https://cache.nixos.org'...
copying path '/nix/store/rbqi7x011x44wl1vs502q0jln01d1qlb-shadow-4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/r9iv5fn17xlhx5xr0v9yyaqwvs9yq5fd-util-linux-2.32.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/kcdgk5ww9h7amv7vk4bmsl2qlhv33z2r-systemd-239' from 'https://cache.nixos.org'...
/nix/store/kcdgk5ww9h7amv7vk4bmsl2qlhv33z2r-systemd-239
```
