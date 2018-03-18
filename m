From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.quazip: 0.7.1 -> 0.7.3
Date: Sun, 18 Mar 2018 19:09:55 +0000
Message-ID: <37334.c374034903@nixpkgs.nixlore.dev>
In-Reply-To: <37334@nixpkgs.nixlore.dev>
References: <37334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37334#issuecomment-374034903
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37334&attempt_id=71854256-ef4c-476e-985c-90995304e26a)

Attempted: libsForQt5.quazip

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8prj641ckhgpa0pp49696gcfcy3qr5dg-quazip-0.7.3
shrinking /nix/store/8prj641ckhgpa0pp49696gcfcy3qr5dg-quazip-0.7.3/lib/libquazip.so.1.0.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8prj641ckhgpa0pp49696gcfcy3qr5dg-quazip-0.7.3/lib
patching script interpreter paths in /nix/store/8prj641ckhgpa0pp49696gcfcy3qr5dg-quazip-0.7.3
checking for references to /build in /nix/store/8prj641ckhgpa0pp49696gcfcy3qr5dg-quazip-0.7.3...
postPatchMkspecs
postPatchMkspecs
/nix/store/8prj641ckhgpa0pp49696gcfcy3qr5dg-quazip-0.7.3
```
