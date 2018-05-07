From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libx86emu: 1.12 -> 1.14
Date: Mon, 07 May 2018 10:04:44 +0000
Message-ID: <40097.c387019385@nixpkgs.nixlore.dev>
In-Reply-To: <40097@nixpkgs.nixlore.dev>
References: <40097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40097#issuecomment-387019385
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40097&attempt_id=8f99d70a-5ec6-4d1d-add6-b0546f437852)

Attempted: libx86emu

Partial log (click to expand)
```
ln -snf libx86emu.so.1 /nix/store/08hada4698cs410np718xbwi4id9vxgb-libx86emu-1.14/lib/libx86emu.so
install -m 644 -D include/x86emu.h /nix/store/08hada4698cs410np718xbwi4id9vxgb-libx86emu-1.14//include/x86emu.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/08hada4698cs410np718xbwi4id9vxgb-libx86emu-1.14
shrinking /nix/store/08hada4698cs410np718xbwi4id9vxgb-libx86emu-1.14/lib/libx86emu.so.1.14
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/08hada4698cs410np718xbwi4id9vxgb-libx86emu-1.14/lib
patching script interpreter paths in /nix/store/08hada4698cs410np718xbwi4id9vxgb-libx86emu-1.14
checking for references to /build in /nix/store/08hada4698cs410np718xbwi4id9vxgb-libx86emu-1.14...
/nix/store/08hada4698cs410np718xbwi4id9vxgb-libx86emu-1.14
```
