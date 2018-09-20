From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libisofs: 1.4.8 -> 1.5.0
Date: Thu, 20 Sep 2018 18:51:05 +0000
Message-ID: <47032.c423293274@nixpkgs.nixlore.dev>
In-Reply-To: <47032@nixpkgs.nixlore.dev>
References: <47032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47032#issuecomment-423293274
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47032&attempt_id=a99196e5-9883-42e3-bb61-bd553eb343c6)

Attempted: libisofs

Partial log (click to expand)
```
 /nix/store/wm8va53fh5158ipi0ic9gir64hrvqv1z-coreutils-8.29/bin/install -c -m 644 libisofs-1.pc '/nix/store/vv5lbgs46432298pcklj3mzp1lh5q0id-libisofs-1.5.0/lib/pkgconfig'
make[1]: Leaving directory '/build/libisofs-1.5.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vv5lbgs46432298pcklj3mzp1lh5q0id-libisofs-1.5.0
shrinking /nix/store/vv5lbgs46432298pcklj3mzp1lh5q0id-libisofs-1.5.0/lib/libisofs.so.6.86.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vv5lbgs46432298pcklj3mzp1lh5q0id-libisofs-1.5.0/lib
patching script interpreter paths in /nix/store/vv5lbgs46432298pcklj3mzp1lh5q0id-libisofs-1.5.0
checking for references to /build in /nix/store/vv5lbgs46432298pcklj3mzp1lh5q0id-libisofs-1.5.0...
/nix/store/vv5lbgs46432298pcklj3mzp1lh5q0id-libisofs-1.5.0
```
