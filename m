From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libimagequant: 2.12.1 -> 2.12.2
Date: Fri, 09 Nov 2018 21:52:14 +0000
Message-ID: <50073.c437506426@nixpkgs.nixlore.dev>
In-Reply-To: <50073@nixpkgs.nixlore.dev>
References: <50073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50073#issuecomment-437506426
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50073&attempt_id=3a1f2281-c9f6-4eb4-9588-9702614f684f)

Attempted: libimagequant

Partial log (click to expand)
```
install -m 644 imagequant.pc /nix/store/596avfcc8cfdky0qbbgnrgskf4x8q605-libimagequant-2.12.2/lib/pkgconfig/imagequant.pc
install -m 644 libimagequant.h /nix/store/596avfcc8cfdky0qbbgnrgskf4x8q605-libimagequant-2.12.2/include/libimagequant.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/596avfcc8cfdky0qbbgnrgskf4x8q605-libimagequant-2.12.2
shrinking /nix/store/596avfcc8cfdky0qbbgnrgskf4x8q605-libimagequant-2.12.2/lib/libimagequant.so.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/596avfcc8cfdky0qbbgnrgskf4x8q605-libimagequant-2.12.2/lib
patching script interpreter paths in /nix/store/596avfcc8cfdky0qbbgnrgskf4x8q605-libimagequant-2.12.2
checking for references to /build in /nix/store/596avfcc8cfdky0qbbgnrgskf4x8q605-libimagequant-2.12.2...
/nix/store/596avfcc8cfdky0qbbgnrgskf4x8q605-libimagequant-2.12.2
```
