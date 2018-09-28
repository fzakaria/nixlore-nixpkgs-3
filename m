From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nethack cross
Date: Fri, 28 Sep 2018 21:49:23 +0000
Message-ID: <47023.c425575741@nixpkgs.nixlore.dev>
In-Reply-To: <47023@nixpkgs.nixlore.dev>
References: <47023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47023#issuecomment-425575741
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47023&attempt_id=a93c94f8-95d0-497b-8e74-3a6913a7c8e6)

Attempted: pkgsCross.raspberryPi.nethack, pkgsCross.raspberryPi.nethack-x11, nethack-x11, nethack-qt, nethack

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/wbha7rl1wdrz4g7v22vi15kv23p9pc70-libSM-1.2.2-armv6l-unknown-linux-gnueabihf-doc
armv6l-unknown-linux-gnueabihf-strip is /nix/store/d49yh2v3rrvvr4784bwpfn4v1c32zzy4-armv6l-unknown-linux-gnueabihf-binutils-2.30/bin/armv6l-unknown-linux-gnueabihf-strip
patching script interpreter paths in /nix/store/wbha7rl1wdrz4g7v22vi15kv23p9pc70-libSM-1.2.2-armv6l-unknown-linux-gnueabihf-doc
checking for references to /build in /nix/store/wbha7rl1wdrz4g7v22vi15kv23p9pc70-libSM-1.2.2-armv6l-unknown-linux-gnueabihf-doc...
cannot build derivation '/nix/store/pfmfzd2a57iac58461qwzbl2dj3l76kw-libXt-1.1.5-armv6l-unknown-linux-gnueabihf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f0vxybfhw3wkqcpz03nhxmj97s1049y9-libXmu-1.1.2-armv6l-unknown-linux-gnueabihf.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/8vsihkhypkj8cwlvwrwwpk5xwkqcsbl6-libXpm-3.5.12-armv6l-unknown-linux-gnueabihf.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/qbzgpizsvxs0c9w96250yi0mpfjzkdv5-libXaw-1.0.13-armv6l-unknown-linux-gnueabihf.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/39agfdir72999pnvsk7cidsyf9nsd6q6-nethack-x11-3.6.1-armv6l-unknown-linux-gnueabihf.drv': 2 dependencies couldn't be built
error: build of '/nix/store/39agfdir72999pnvsk7cidsyf9nsd6q6-nethack-x11-3.6.1-armv6l-unknown-linux-gnueabihf.drv' failed
```
