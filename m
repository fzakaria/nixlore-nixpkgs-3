From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: 3.6.1 -> 3.6.2
Date: Sat, 07 Apr 2018 18:28:31 +0000
Message-ID: <38565.c379489633@nixpkgs.nixlore.dev>
In-Reply-To: <38565@nixpkgs.nixlore.dev>
References: <38565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38565#issuecomment-379489633
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38565&attempt_id=0b9a1cad-c116-426a-a290-c99ea9d1d850)

Attempted: geos

Partial log (click to expand)
```
make[1]: Leaving directory '/build/geos-3.6.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bxfdlkcgkhr4g4hmikm0xkfpj55wzxcb-geos-3.6.2
shrinking /nix/store/bxfdlkcgkhr4g4hmikm0xkfpj55wzxcb-geos-3.6.2/lib/libgeos_c.so.1.10.2
shrinking /nix/store/bxfdlkcgkhr4g4hmikm0xkfpj55wzxcb-geos-3.6.2/lib/libgeos-3.6.2.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bxfdlkcgkhr4g4hmikm0xkfpj55wzxcb-geos-3.6.2/lib  /nix/store/bxfdlkcgkhr4g4hmikm0xkfpj55wzxcb-geos-3.6.2/bin
patching script interpreter paths in /nix/store/bxfdlkcgkhr4g4hmikm0xkfpj55wzxcb-geos-3.6.2
/nix/store/bxfdlkcgkhr4g4hmikm0xkfpj55wzxcb-geos-3.6.2/bin/geos-config: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/bxfdlkcgkhr4g4hmikm0xkfpj55wzxcb-geos-3.6.2...
```
