From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: cross-fixes
Date: Thu, 29 Nov 2018 04:50:11 +0000
Message-ID: <51180.c442705585@nixpkgs.nixlore.dev>
In-Reply-To: <51180@nixpkgs.nixlore.dev>
References: <51180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51180#issuecomment-442705585
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51180&attempt_id=e542ad5c-2d01-4f7d-bf8f-35b567e6c247)

Attempted: cups, luaPackages.luasocket, xorg.libX11, xorg.libXv

Partial log (click to expand)
```
gzipping man pages under /nix/store/j6w4rsi5ypka7zn114mqxpp3cshr1kqy-avahi-0.7/share/man/
strip is /nix/store/6yjvaipy9zffribmc4l13c7i8k19ama5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j6w4rsi5ypka7zn114mqxpp3cshr1kqy-avahi-0.7/lib  /nix/store/j6w4rsi5ypka7zn114mqxpp3cshr1kqy-avahi-0.7/bin  /nix/store/j6w4rsi5ypka7zn114mqxpp3cshr1kqy-avahi-0.7/sbin
patching script interpreter paths in /nix/store/j6w4rsi5ypka7zn114mqxpp3cshr1kqy-avahi-0.7
/nix/store/j6w4rsi5ypka7zn114mqxpp3cshr1kqy-avahi-0.7/etc/avahi/avahi-autoipd.action: interpreter directive changed from "/bin/sh" to "/nix/store/vljll3kz8qqmchp8qrvmdf332sg6in4a-bash-4.4-p23/bin/sh"
/nix/store/j6w4rsi5ypka7zn114mqxpp3cshr1kqy-avahi-0.7/etc/avahi/avahi-dnsconfd.action: interpreter directive changed from "/bin/sh" to "/nix/store/vljll3kz8qqmchp8qrvmdf332sg6in4a-bash-4.4-p23/bin/sh"
checking for references to /build/ in /nix/store/j6w4rsi5ypka7zn114mqxpp3cshr1kqy-avahi-0.7...
moving /nix/store/j6w4rsi5ypka7zn114mqxpp3cshr1kqy-avahi-0.7/sbin/* to /nix/store/j6w4rsi5ypka7zn114mqxpp3cshr1kqy-avahi-0.7/bin
cannot build derivation '/nix/store/aj4c91zkxiv9l2zci1g85fnd9p8n0xdg-cups-2.2.6.drv': 2 dependencies couldn't be built
error: build of '/nix/store/aj4c91zkxiv9l2zci1g85fnd9p8n0xdg-cups-2.2.6.drv' failed
```
