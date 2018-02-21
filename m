From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapraid: 11.1 -> 11.2
Date: Wed, 21 Feb 2018 13:55:55 +0000
Message-ID: <35272.c367333126@nixpkgs.nixlore.dev>
In-Reply-To: <35272@nixpkgs.nixlore.dev>
References: <35272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35272#issuecomment-367333126
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35272&attempt_id=f47b262d-de0a-4572-a381-1925e99eb66b)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/snapraid'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2a6ay6v413n7pb458x8m8ixnhm0z430q-snapraid-11.2
shrinking /nix/store/2a6ay6v413n7pb458x8m8ixnhm0z430q-snapraid-11.2/bin/snapraid
gzipping man pages under /nix/store/2a6ay6v413n7pb458x8m8ixnhm0z430q-snapraid-11.2/share/man/
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2a6ay6v413n7pb458x8m8ixnhm0z430q-snapraid-11.2/bin
patching script interpreter paths in /nix/store/2a6ay6v413n7pb458x8m8ixnhm0z430q-snapraid-11.2
checking for references to /build in /nix/store/2a6ay6v413n7pb458x8m8ixnhm0z430q-snapraid-11.2...
/nix/store/2a6ay6v413n7pb458x8m8ixnhm0z430q-snapraid-11.2
```
