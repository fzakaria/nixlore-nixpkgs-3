From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nethack cross
Date: Fri, 28 Sep 2018 22:06:27 +0000
Message-ID: <47023.c425579200@nixpkgs.nixlore.dev>
In-Reply-To: <47023@nixpkgs.nixlore.dev>
References: <47023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47023#issuecomment-425579200
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47023&attempt_id=92ed2c00-55a5-49ea-b7f6-b0906f68c780)

Attempted: pkgsCross.raspberryPi.nethack, pkgsCross.raspberryPi.nethack-x11, nethack-x11, nethack-qt, nethack

Partial log (click to expand)
```
builder for '/nix/store/1ry8h3scz5vg31mk54xjn0kni3lykg7y-xcb-proto-1.12-armv6l-unknown-linux-gnueabihf.drv' failed with exit code 1
cannot build derivation '/nix/store/lgcisc1qyf23p7pq4pwkjp5r0asqawwc-libxcb-1.12-armv6l-unknown-linux-gnueabihf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/12mpri7m5z1qb6jgcyprdwh4vqjgd83c-libX11-1.6.6-armv6l-unknown-linux-gnueabihf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/br1q7gyjlh7w7g4s0lf669np8c61ab3b-libXext-1.3.3-armv6l-unknown-linux-gnueabihf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/py6d3k8jni6n1kcgasgsnrfpj9l1bqj3-libXt-1.1.5-armv6l-unknown-linux-gnueabihf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lzzbb23sfl4xbrmrh4kji9a3yg9y9fv4-libXmu-1.1.2-armv6l-unknown-linux-gnueabihf.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/zgkghrh6dfag2xbnyck9j2v7lxr1r5nq-libXpm-3.5.12-armv6l-unknown-linux-gnueabihf.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/2wprj13ic3xka9zzzmqy3s4ma2nryff3-libXaw-1.0.13-armv6l-unknown-linux-gnueabihf.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/qa7vwwcc4j2ijh4bj9my913bkm7xqqn5-nethack-x11-3.6.1-armv6l-unknown-linux-gnueabihf.drv': 2 dependencies couldn't be built
error: build of '/nix/store/qa7vwwcc4j2ijh4bj9my913bkm7xqqn5-nethack-x11-3.6.1-armv6l-unknown-linux-gnueabihf.drv' failed
```
