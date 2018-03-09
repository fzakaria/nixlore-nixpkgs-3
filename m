From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luaposix: 33.4.0 -> 34.0.4, add dependencies
Date: Fri, 09 Mar 2018 11:05:42 +0000
Message-ID: <35581.c371783065@nixpkgs.nixlore.dev>
In-Reply-To: <35581@nixpkgs.nixlore.dev>
References: <35581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35581#issuecomment-371783065
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35581&attempt_id=9ca00f2b-7307-4607-abae-3103262cd387)

Partial log (click to expand)
```
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n9bsrlwxxqb288mhv81jffqa2vz2kd5v-lua5.1-bit32-5.3.0
shrinking /nix/store/n9bsrlwxxqb288mhv81jffqa2vz2kd5v-lua5.1-bit32-5.3.0/lib/lua/5.1/bit32.so
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/n9bsrlwxxqb288mhv81jffqa2vz2kd5v-lua5.1-bit32-5.3.0/lib
patching script interpreter paths in /nix/store/n9bsrlwxxqb288mhv81jffqa2vz2kd5v-lua5.1-bit32-5.3.0
checking for references to /build in /nix/store/n9bsrlwxxqb288mhv81jffqa2vz2kd5v-lua5.1-bit32-5.3.0...
/nix/store/n9bsrlwxxqb288mhv81jffqa2vz2kd5v-lua5.1-bit32-5.3.0
```
