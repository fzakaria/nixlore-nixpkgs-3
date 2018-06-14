From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libndp: 1.6 -> 1.7
Date: Thu, 14 Jun 2018 13:43:23 +0000
Message-ID: <42003.c397300570@nixpkgs.nixlore.dev>
In-Reply-To: <42003@nixpkgs.nixlore.dev>
References: <42003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42003#issuecomment-397300570
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42003&attempt_id=32dc3df3-1102-401c-88e2-4db96135b73d)

Attempted: libndp

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hpynk3mbdaldqz2fhs4s0x0dv2mdsk39-libndp-1.7
shrinking /nix/store/hpynk3mbdaldqz2fhs4s0x0dv2mdsk39-libndp-1.7/bin/ndptool
shrinking /nix/store/hpynk3mbdaldqz2fhs4s0x0dv2mdsk39-libndp-1.7/lib/libndp.so.0.1.1
gzipping man pages under /nix/store/hpynk3mbdaldqz2fhs4s0x0dv2mdsk39-libndp-1.7/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hpynk3mbdaldqz2fhs4s0x0dv2mdsk39-libndp-1.7/lib  /nix/store/hpynk3mbdaldqz2fhs4s0x0dv2mdsk39-libndp-1.7/bin
patching script interpreter paths in /nix/store/hpynk3mbdaldqz2fhs4s0x0dv2mdsk39-libndp-1.7
checking for references to /build in /nix/store/hpynk3mbdaldqz2fhs4s0x0dv2mdsk39-libndp-1.7...
/nix/store/hpynk3mbdaldqz2fhs4s0x0dv2mdsk39-libndp-1.7
```
