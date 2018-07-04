From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: 0.46.1 -> 0.47.0
Date: Wed, 04 Jul 2018 14:25:22 +0000
Message-ID: <42994.c402494276@nixpkgs.nixlore.dev>
In-Reply-To: <42994@nixpkgs.nixlore.dev>
References: <42994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42994#issuecomment-402494276
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42994&attempt_id=09264d4f-5a53-4556-88a2-c307a533cfb7)

Attempted: meson

Partial log (click to expand)
```
cannot build derivation '/nix/store/s2xz8nmjvjjb5c44bhgnvs68prsrlj9d-bootstrap_cmds-dev-tools-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/2v4w7s1xhqx07skjzy17z6f87ans40d8-xnu-osx-10.11.6.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/lhkrzrf0md733rysx7zlp0kf1rhgakh2-IOKit-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hv5cdflamilmbcd1paz1gda958nlh8zf-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/1k5bdknsmsv9dggah1aj1hx1lmr53axy-python3-3.6.6.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/bjpnp5vrrwi34v8rmmqmwgh7fyh62jiz-hook.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/hbc3pvind1pl9y5wzdsa3crsjc6npq1i-python3.6-bootstrapped-pip-10.0.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/jr7ifkcyvdyccq83qwm7p6bk0y32fyxz-python3.6-setuptools-39.2.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/hwf810xlgklchfz2s5ka1d409m412asf-meson-0.47.0.drv': 10 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/hwf810xlgklchfz2s5ka1d409m412asf-meson-0.47.0.drv' failed
```
