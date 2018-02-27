From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraw1394: 2.1.1 -> 2.1.2
Date: Tue, 27 Feb 2018 05:57:55 +0000
Message-ID: <35798.c368756781@nixpkgs.nixlore.dev>
In-Reply-To: <35798@nixpkgs.nixlore.dev>
References: <35798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35798#issuecomment-368756781
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35798&attempt_id=547f10b2-613f-4b3a-97f5-39f79f8576c2)

Partial log (click to expand)
```
shrinking /nix/store/0zvv2ph5n4rpgxg5rbjs7k4spdmnk40x-libraw1394-2.1.2/bin/dumpiso
shrinking /nix/store/0zvv2ph5n4rpgxg5rbjs7k4spdmnk40x-libraw1394-2.1.2/bin/sendiso
shrinking /nix/store/0zvv2ph5n4rpgxg5rbjs7k4spdmnk40x-libraw1394-2.1.2/bin/testlibraw
shrinking /nix/store/0zvv2ph5n4rpgxg5rbjs7k4spdmnk40x-libraw1394-2.1.2/lib/libraw1394.so.11.1.0
gzipping man pages under /nix/store/0zvv2ph5n4rpgxg5rbjs7k4spdmnk40x-libraw1394-2.1.2/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0zvv2ph5n4rpgxg5rbjs7k4spdmnk40x-libraw1394-2.1.2/lib  /nix/store/0zvv2ph5n4rpgxg5rbjs7k4spdmnk40x-libraw1394-2.1.2/bin
patching script interpreter paths in /nix/store/0zvv2ph5n4rpgxg5rbjs7k4spdmnk40x-libraw1394-2.1.2
checking for references to /build in /nix/store/0zvv2ph5n4rpgxg5rbjs7k4spdmnk40x-libraw1394-2.1.2...
/nix/store/0zvv2ph5n4rpgxg5rbjs7k4spdmnk40x-libraw1394-2.1.2
```
