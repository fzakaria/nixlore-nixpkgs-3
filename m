From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtirpc: 1.0.3 -> 1.1.4
Date: Thu, 30 Aug 2018 21:43:17 +0000
Message-ID: <45815.c417476661@nixpkgs.nixlore.dev>
In-Reply-To: <45815@nixpkgs.nixlore.dev>
References: <45815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45815#issuecomment-417476661
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45815&attempt_id=99e63f05-ab04-4847-b3de-6f77edd60f80)

Attempted: libtirpc

Partial log (click to expand)
```
make[1]: Leaving directory '/build/libtirpc-1.1.4'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y2bxn85wghigrmhcjy1jy3xs6v4vdmqd-libtirpc-1.1.4
shrinking /nix/store/y2bxn85wghigrmhcjy1jy3xs6v4vdmqd-libtirpc-1.1.4/lib/libtirpc.so.3.0.0
gzipping man pages under /nix/store/y2bxn85wghigrmhcjy1jy3xs6v4vdmqd-libtirpc-1.1.4/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y2bxn85wghigrmhcjy1jy3xs6v4vdmqd-libtirpc-1.1.4/lib
patching script interpreter paths in /nix/store/y2bxn85wghigrmhcjy1jy3xs6v4vdmqd-libtirpc-1.1.4
checking for references to /build in /nix/store/y2bxn85wghigrmhcjy1jy3xs6v4vdmqd-libtirpc-1.1.4...
/nix/store/y2bxn85wghigrmhcjy1jy3xs6v4vdmqd-libtirpc-1.1.4
```
