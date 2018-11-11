From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "emulator" function to systems
Date: Sun, 11 Nov 2018 00:04:13 +0000
Message-ID: <50212.c437631837@nixpkgs.nixlore.dev>
In-Reply-To: <50212@nixpkgs.nixlore.dev>
References: <50212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50212#issuecomment-437631837
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50212&attempt_id=8ac1981a-d329-4969-a321-ba21335bce50)

Attempted: libxml2, talloc

The following builds were skipped because they don't evaluate on x86_64-darwin: unscd

Partial log (click to expand)
```
post-installation fixup
/nix/store/aaq57h07ph8fxj1aqlwhzpwhszwqjmzr-talloc-2.1.14/lib/libpytalloc-util.2.1.14.dylib: fixing dylib
/nix/store/aaq57h07ph8fxj1aqlwhzpwhszwqjmzr-talloc-2.1.14/lib/libtalloc-compat1-2.1.14.dylib: fixing dylib
/nix/store/aaq57h07ph8fxj1aqlwhzpwhszwqjmzr-talloc-2.1.14/lib/libtalloc.2.1.14.dylib: fixing dylib
gzipping man pages under /nix/store/aaq57h07ph8fxj1aqlwhzpwhszwqjmzr-talloc-2.1.14/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/aaq57h07ph8fxj1aqlwhzpwhszwqjmzr-talloc-2.1.14/lib
patching script interpreter paths in /nix/store/aaq57h07ph8fxj1aqlwhzpwhszwqjmzr-talloc-2.1.14
/nix/store/fy1lmal54cgkr714fv1iy3m5wprjks2h-libxml2-2.9.8-bin
/nix/store/aaq57h07ph8fxj1aqlwhzpwhszwqjmzr-talloc-2.1.14
```
