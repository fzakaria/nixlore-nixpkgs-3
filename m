From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nethack cross
Date: Thu, 20 Sep 2018 18:36:31 +0000
Message-ID: <47023.c423288760@nixpkgs.nixlore.dev>
In-Reply-To: <47023@nixpkgs.nixlore.dev>
References: <47023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47023#issuecomment-423288760
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47023&attempt_id=2c0e5eb2-381f-4901-8f32-5af6fcc382c9)

Attempted: pkgsCross.raspberryPi.nethack, pkgsCross.aarch64-multiplatform.nethack, nethack, nethack-qt

Partial log (click to expand)
```
shrinking /nix/store/6j5y98xby3dj62kkxw0iiikxpzpyxca4-nethack-3.6.1-armv6l-unknown-linux-gnueabihf/libexec/nethack/dgn_comp
shrinking /nix/store/6j5y98xby3dj62kkxw0iiikxpzpyxca4-nethack-3.6.1-armv6l-unknown-linux-gnueabihf/libexec/nethack/makedefs
shrinking /nix/store/6j5y98xby3dj62kkxw0iiikxpzpyxca4-nethack-3.6.1-armv6l-unknown-linux-gnueabihf/games/lib/nethackdir/recover
shrinking /nix/store/6j5y98xby3dj62kkxw0iiikxpzpyxca4-nethack-3.6.1-armv6l-unknown-linux-gnueabihf/games/lib/nethackdir/nethack
armv6l-unknown-linux-gnueabihf-strip is /nix/store/wxkx33zsws3ahjiqb91qasnpdbr8fc7b-armv6l-unknown-linux-gnueabihf-binutils-2.30/bin/armv6l-unknown-linux-gnueabihf-strip
stripping (with command armv6l-unknown-linux-gnueabihf-strip and flags -S) in /nix/store/6j5y98xby3dj62kkxw0iiikxpzpyxca4-nethack-3.6.1-armv6l-unknown-linux-gnueabihf/libexec  /nix/store/6j5y98xby3dj62kkxw0iiikxpzpyxca4-nethack-3.6.1-armv6l-unknown-linux-gnueabihf/bin
patching script interpreter paths in /nix/store/6j5y98xby3dj62kkxw0iiikxpzpyxca4-nethack-3.6.1-armv6l-unknown-linux-gnueabihf
/nix/store/6j5y98xby3dj62kkxw0iiikxpzpyxca4-nethack-3.6.1-armv6l-unknown-linux-gnueabihf/games/nethack: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/6j5y98xby3dj62kkxw0iiikxpzpyxca4-nethack-3.6.1-armv6l-unknown-linux-gnueabihf...
error: build of '/nix/store/5d27yina610rjxn8279znvacpa033xwg-nethack-qt-3.6.1.drv' failed
```
