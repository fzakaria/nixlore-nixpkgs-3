From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluez: use python3
Date: Sun, 05 Aug 2018 23:00:17 +0000
Message-ID: <44398.c410554756@nixpkgs.nixlore.dev>
In-Reply-To: <44398@nixpkgs.nixlore.dev>
References: <44398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44398#issuecomment-410554756
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44398&attempt_id=2e1382bc-255e-409d-8d04-bf7778bbe339)

Attempted: blueman, bluez

Partial log (click to expand)
```
cannot build derivation '/nix/store/y4c8f0hmf3dn42ch28avw9ivsfyrfrz6-bluez-5.50.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/7452ni8m8kzi698sq8xx5176rn7yx30g-gtk+3-3.22.30.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/d77gqy360z5j0l84laaa3b483cwdvyj2-libgsf-1.14.42.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f12pzxr8q93rz2qlxqnvh2h9zzqjwkcz-libnotify-0.7.7.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/h0825d7cbhyl5545zfb32p6xmqqvgcds-librsvg-2.42.4.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/x217rjniw7bf63dai77qkb67nh4djh64-openobex-1.7.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0amzrqm02navy6lwflw74hfg28gs1fy3-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/62cawnsaqp9rs6hkyxd56cn0xly3m7gr-obex-data-server-0.4.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/pp1vywkyiwsz0hjw77b323qw08lhyhp7-blueman-2.0.5.drv': 10 dependencies couldn't be built
error: build of '/nix/store/pp1vywkyiwsz0hjw77b323qw08lhyhp7-blueman-2.0.5.drv', '/nix/store/y4c8f0hmf3dn42ch28avw9ivsfyrfrz6-bluez-5.50.drv' failed
```
