From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspberrypifw: fix cross 'builds'
Date: Thu, 02 Aug 2018 19:04:25 +0000
Message-ID: <44349.c410034408@nixpkgs.nixlore.dev>
In-Reply-To: <44349@nixpkgs.nixlore.dev>
References: <44349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44349#issuecomment-410034408
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44349&attempt_id=954ec187-f736-4bf9-b0b9-31d86fcb2e49)

Attempted: pkgsCross.raspberryPi.raspberrypiWirelessFirmware

Partial log (click to expand)
```
post-installation fixup
patching script interpreter paths in /nix/store/j3q1fga69iyxr7gd5r8j8nx2hidp4w3z-armv6l-unknown-linux-gnueabihf-stage-static-gcc-debug-wrapper-7.3.0
building '/nix/store/cr067wcz3jva6s4a2b6bkqi33l3dwva2-stdenv-darwin.drv'...
cannot build derivation '/nix/store/jrlhaz3vcd58jg5ii4l2aama5xii54qp-glibc-2.27-armv6l-unknown-linux-gnueabihf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bb47wkwzmii22wk7bn6mgbkl8hph5l6d-armv6l-unknown-linux-gnueabihf-binutils-wrapper-2.30.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5afw0blzkkdfnxj7zk46hl2c7wb02yi7-armv6l-unknown-linux-gnueabihf-stage-final-gcc-debug-7.3.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/820kw5613vhaa30i2idczmgx986y3fr3-armv6l-unknown-linux-gnueabihf-stage-final-gcc-debug-wrapper-7.3.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/1cx81ax9ndsah42m0nyrh51y63jbzmdr-stdenv-darwin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ri5lnnzk6zz8z7w88l0bjv4kgywmdf1f-raspberrypi-wireless-firmware-2018-05-30-armv6l-unknown-linux-gnueabihf.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ri5lnnzk6zz8z7w88l0bjv4kgywmdf1f-raspberrypi-wireless-firmware-2018-05-30-armv6l-unknown-linux-gnueabihf.drv' failed
```
