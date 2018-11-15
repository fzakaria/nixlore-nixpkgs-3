From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: 2.7 -> 2.9
Date: Thu, 15 Nov 2018 07:27:01 +0000
Message-ID: <50362.c438943594@nixpkgs.nixlore.dev>
In-Reply-To: <50362@nixpkgs.nixlore.dev>
References: <50362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50362#issuecomment-438943594
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50362&attempt_id=f4fb96cf-4224-4b7d-b9cb-2c8f14d300da)

Attempted: x265

Partial log (click to expand)
```
shrinking /nix/store/623f5wz8ccki85qm806c7ffr6jzakw2a-yasm-1.3.0/bin/vsyasm
shrinking /nix/store/623f5wz8ccki85qm806c7ffr6jzakw2a-yasm-1.3.0/bin/ytasm
shrinking /nix/store/623f5wz8ccki85qm806c7ffr6jzakw2a-yasm-1.3.0/bin/yasm
gzipping man pages under /nix/store/623f5wz8ccki85qm806c7ffr6jzakw2a-yasm-1.3.0/share/man/
strip is /nix/store/s2azzxwmnjql93c8xwrdhp48xrmki1yz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/623f5wz8ccki85qm806c7ffr6jzakw2a-yasm-1.3.0/lib  /nix/store/623f5wz8ccki85qm806c7ffr6jzakw2a-yasm-1.3.0/bin
patching script interpreter paths in /nix/store/623f5wz8ccki85qm806c7ffr6jzakw2a-yasm-1.3.0
checking for references to /build in /nix/store/623f5wz8ccki85qm806c7ffr6jzakw2a-yasm-1.3.0...
cannot build derivation '/nix/store/x75962plw7i58dpcgrdpsck19n6m65l0-x265-2.9.drv': 1 dependencies couldn't be built
error: build of '/nix/store/x75962plw7i58dpcgrdpsck19n6m65l0-x265-2.9.drv' failed
```
