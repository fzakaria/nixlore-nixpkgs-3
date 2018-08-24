From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpad: 5.0.0 -> 5.1.0
Date: Fri, 24 Aug 2018 01:06:24 +0000
Message-ID: <45529.c415619523@nixpkgs.nixlore.dev>
In-Reply-To: <45529@nixpkgs.nixlore.dev>
References: <45529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45529#issuecomment-415619523
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45529&attempt_id=575c36c3-5a52-44d5-af65-73900f96098b)

Attempted: xpad

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/dbdhhzxhfwrrq24w4mr0pgxfq349ph2i-xpad-5.1.0/bin/xpad
shrinking RPATHs of ELF executables and libraries in /nix/store/dbdhhzxhfwrrq24w4mr0pgxfq349ph2i-xpad-5.1.0
shrinking /nix/store/dbdhhzxhfwrrq24w4mr0pgxfq349ph2i-xpad-5.1.0/bin/.xpad-wrapped
gzipping man pages under /nix/store/dbdhhzxhfwrrq24w4mr0pgxfq349ph2i-xpad-5.1.0/share/man/
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/dbdhhzxhfwrrq24w4mr0pgxfq349ph2i-xpad-5.1.0/bin
patching script interpreter paths in /nix/store/dbdhhzxhfwrrq24w4mr0pgxfq349ph2i-xpad-5.1.0
checking for references to /build in /nix/store/dbdhhzxhfwrrq24w4mr0pgxfq349ph2i-xpad-5.1.0...
/nix/store/dbdhhzxhfwrrq24w4mr0pgxfq349ph2i-xpad-5.1.0
```
