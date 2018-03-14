From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf: 20170709 -> 20180129
Date: Wed, 14 Mar 2018 21:00:14 +0000
Message-ID: <37025.c373172988@nixpkgs.nixlore.dev>
In-Reply-To: <37025@nixpkgs.nixlore.dev>
References: <37025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37025#issuecomment-373172988
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37025&attempt_id=c2eda1fd-806a-4001-a212-f820dd91fc22)

Attempted: libdwarf, dwarfdump

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q4041zblw79ai4wnkx6d9171rz5msdg2-dwarfdump-20180129
shrinking /nix/store/q4041zblw79ai4wnkx6d9171rz5msdg2-dwarfdump-20180129/bin/dwarfdump
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/q4041zblw79ai4wnkx6d9171rz5msdg2-dwarfdump-20180129/bin
patching script interpreter paths in /nix/store/q4041zblw79ai4wnkx6d9171rz5msdg2-dwarfdump-20180129
checking for references to /build in /nix/store/q4041zblw79ai4wnkx6d9171rz5msdg2-dwarfdump-20180129...
/nix/store/2nfsq9m2i1lcr5x3z5c87ikcdp8l87s5-libdwarf-20180129
/nix/store/q4041zblw79ai4wnkx6d9171rz5msdg2-dwarfdump-20180129
```
