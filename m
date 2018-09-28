From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nethack cross
Date: Fri, 28 Sep 2018 22:10:59 +0000
Message-ID: <47023.c425580126@nixpkgs.nixlore.dev>
In-Reply-To: <47023@nixpkgs.nixlore.dev>
References: <47023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47023#issuecomment-425580126
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47023&attempt_id=c255d9ae-d048-43d0-9ac4-f7d3cf9b0822)

Attempted: pkgsCross.raspberryPi.nethack, pkgsCross.raspberryPi.nethack-x11, nethack-qt, nethack

The following builds were skipped because they don't evaluate on x86_64-darwin: nethack-x11

Partial log (click to expand)
```
cannot build derivation '/nix/store/m6yax5q6v2ibmmwdkaaphnaxhzxs394r-util-linux-2.32.1-armv6l-unknown-linux-gnueabihf.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/vmjai4b3qcn5v27z457z4hy498zhyyr6-libSM-1.2.2-armv6l-unknown-linux-gnueabihf.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/3kg4mz9ryc8dpy7k88mfkiycj9b4rwy1-libX11-1.6.6-armv6l-unknown-linux-gnueabihf.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/h6spmhhikinbb8zy0hicq7jwjh69bp8y-libXext-1.3.3-armv6l-unknown-linux-gnueabihf.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/mzr60ws9fc79bj5m8cxm6ynd3j3p7225-libXt-1.1.5-armv6l-unknown-linux-gnueabihf.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/ajk9r12hz4x6cf0irfq9wq8xj11f4vbc-libXmu-1.1.2-armv6l-unknown-linux-gnueabihf.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/4fjxxxf31xbbp0n4yrjz5blflgwf5a9m-libXpm-3.5.12-armv6l-unknown-linux-gnueabihf.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/6y3shdzk4aw7ms8brw0zgbkyr3ms23p6-libXaw-1.0.13-armv6l-unknown-linux-gnueabihf.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/1bnpif8d6ays7wkicq516n3knhkrm3wj-nethack-x11-3.6.1-armv6l-unknown-linux-gnueabihf.drv': 7 dependencies couldn't be built
error: build of '/nix/store/1bnpif8d6ays7wkicq516n3knhkrm3wj-nethack-x11-3.6.1-armv6l-unknown-linux-gnueabihf.drv', '/nix/store/3rd3wlwspamvz0vhh8nz8aavpik7vcbs-nethack-3.6.1-armv6l-unknown-linux-gnueabihf.drv', '/nix/store/9h1b2jizjcabn5mzdmfzhpir79pa5b8i-nethack-qt-3.6.1.drv' failed
```
