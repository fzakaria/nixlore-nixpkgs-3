From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.29.0 -> 1.29.1
Date: Tue, 17 Jul 2018 02:19:23 +0000
Message-ID: <43647.c405438050@nixpkgs.nixlore.dev>
In-Reply-To: <43647@nixpkgs.nixlore.dev>
References: <43647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43647#issuecomment-405438050
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43647&attempt_id=4c06e561-24a2-4833-ab25-d43399e54fc7)

Attempted: pkgsMusl.utillinux

Partial log (click to expand)
```
cannot build derivation '/nix/store/0d7j8i81r0n68fv8psjxykv96rs0w3qb-libmicrohttpd-0.9.59.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/vg1fb0xgy1l69wl23lga7s249affcwjq-meson-0.47.0.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/cjkwmpmg9j8ipqw346kk77vdmq5z5cbn-python3.6-lxml-4.2.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/kfmvnqqmcvlck9p6hnbb4ynl3bgl508x-python3-3.6.6-env.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/f7x55vs97dhhk9l512s20r63v4xihb1j-shadow-4.5.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/afy1hdk5vybyl7yhic96fiz89q84f27p-util-linux-2.32.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/zgr7h30nhh508ffqspyjy2ibk92qwzfr-glib-2.56.0.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/4siccmfv9syf93ii51wmsmzl4yjl9d4w-systemd-238.drv': 41 dependencies couldn't be built
cannot build derivation '/nix/store/wjqf4dfv0gpiypkp78gp051xhav7h73x-util-linux-2.32.drv': 8 dependencies couldn't be built
error: build of '/nix/store/wjqf4dfv0gpiypkp78gp051xhav7h73x-util-linux-2.32.drv' failed
```
