From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libndp: 1.6 -> 1.7
Date: Thu, 14 Jun 2018 12:06:59 +0000
Message-ID: <42003.c397270952@nixpkgs.nixlore.dev>
In-Reply-To: <42003@nixpkgs.nixlore.dev>
References: <42003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42003#issuecomment-397270952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42003&attempt_id=2f9b95ad-e699-4cc0-99b3-7198e26e1bf3)

Attempted: libndp

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yvnkz9g40hkqix8416bk0s6g844g37q1-libndp-1.7
shrinking /nix/store/yvnkz9g40hkqix8416bk0s6g844g37q1-libndp-1.7/bin/ndptool
shrinking /nix/store/yvnkz9g40hkqix8416bk0s6g844g37q1-libndp-1.7/lib/libndp.so.0.1.1
gzipping man pages under /nix/store/yvnkz9g40hkqix8416bk0s6g844g37q1-libndp-1.7/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yvnkz9g40hkqix8416bk0s6g844g37q1-libndp-1.7/lib  /nix/store/yvnkz9g40hkqix8416bk0s6g844g37q1-libndp-1.7/bin
patching script interpreter paths in /nix/store/yvnkz9g40hkqix8416bk0s6g844g37q1-libndp-1.7
checking for references to /build in /nix/store/yvnkz9g40hkqix8416bk0s6g844g37q1-libndp-1.7...
/nix/store/yvnkz9g40hkqix8416bk0s6g844g37q1-libndp-1.7
```
