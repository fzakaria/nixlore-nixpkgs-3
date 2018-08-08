From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libx86emu: 1.14 -> 2.0
Date: Wed, 08 Aug 2018 20:53:55 +0000
Message-ID: <44757.c411548751@nixpkgs.nixlore.dev>
In-Reply-To: <44757@nixpkgs.nixlore.dev>
References: <44757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44757#issuecomment-411548751
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44757&attempt_id=649d514d-ef49-47c6-a244-4e74e0308acc)

Attempted: libx86emu

Partial log (click to expand)
```
ln -snf libx86emu.so.2 /nix/store/9984lh9g0h5lzm4swbq31gmvrmw40ar9-libx86emu-2.0/lib/libx86emu.so
install -m 644 -D include/x86emu.h /nix/store/9984lh9g0h5lzm4swbq31gmvrmw40ar9-libx86emu-2.0//include/x86emu.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9984lh9g0h5lzm4swbq31gmvrmw40ar9-libx86emu-2.0
shrinking /nix/store/9984lh9g0h5lzm4swbq31gmvrmw40ar9-libx86emu-2.0/lib/libx86emu.so.2.0
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9984lh9g0h5lzm4swbq31gmvrmw40ar9-libx86emu-2.0/lib
patching script interpreter paths in /nix/store/9984lh9g0h5lzm4swbq31gmvrmw40ar9-libx86emu-2.0
checking for references to /build in /nix/store/9984lh9g0h5lzm4swbq31gmvrmw40ar9-libx86emu-2.0...
/nix/store/9984lh9g0h5lzm4swbq31gmvrmw40ar9-libx86emu-2.0
```
