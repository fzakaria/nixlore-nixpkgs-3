From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init libbraiding and libhomfly
Date: Sun, 05 Aug 2018 15:06:49 +0000
Message-ID: <44506.c410526338@nixpkgs.nixlore.dev>
In-Reply-To: <44506@nixpkgs.nixlore.dev>
References: <44506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44506#issuecomment-410526338
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44506&attempt_id=651cc92e-fc36-4ae0-ba2f-c595317ed80f)

Attempted: libbraiding, libhomfly

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p3hazrj38xf9bz6vfc15z45l3p1i7j8m-libbraiding-1.0
shrinking /nix/store/p3hazrj38xf9bz6vfc15z45l3p1i7j8m-libbraiding-1.0/lib/libbraiding.so.0.0.0
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p3hazrj38xf9bz6vfc15z45l3p1i7j8m-libbraiding-1.0/lib
patching script interpreter paths in /nix/store/p3hazrj38xf9bz6vfc15z45l3p1i7j8m-libbraiding-1.0
checking for references to /build in /nix/store/p3hazrj38xf9bz6vfc15z45l3p1i7j8m-libbraiding-1.0...
/nix/store/p3hazrj38xf9bz6vfc15z45l3p1i7j8m-libbraiding-1.0
/nix/store/m6wjb4nbs3jss1rgsi3fzni13pfcllki-llibhomfly-1.02r5
```
