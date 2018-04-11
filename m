From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus-glib: 0.108 -> 0.110
Date: Wed, 11 Apr 2018 15:23:55 +0000
Message-ID: <38736.c380492550@nixpkgs.nixlore.dev>
In-Reply-To: <38736@nixpkgs.nixlore.dev>
References: <38736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38736#issuecomment-380492550
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38736&attempt_id=604c95d0-b127-424d-a982-7c11488c52dd)

Attempted: dbus-glib

Partial log (click to expand)
```
cannot build derivation '/nix/store/4xckp18k41awaa0sv06vcq1ga1niyym0-python-2.7.14.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6a6asqi92skpry0c9g3awhrpfl5n8ppw-glib-2.56.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0mlcx18lmnk42pzjg210zm9ifjqs0s5w-libxml2-2.9.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p53g0anscf0bc67kspd0i0d8n7lz4kha-xcb-proto-1.12.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vqfafflsxljyq673j2b9ln41459fzip6-libxslt-1.1.32.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/phycs8531vcafilwq0mwqk9yvxf808x6-libxcb-1.12.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hdwjkn3bnqk5f6kbx6wdzhnjpl0g1c8w-libX11-1.6.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wpx5a9k4vy3ly819z2bvl72lvw3hhv3a-dbus-1.12.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zqx0vyf5p5s6gd2im04habh17j7ngw9z-dbus-glib-0.110.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/zqx0vyf5p5s6gd2im04habh17j7ngw9z-dbus-glib-0.110.drv' failed
```
