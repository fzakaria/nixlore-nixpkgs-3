From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.19.2 -> 1.20.0
Date: Fri, 06 Apr 2018 20:20:07 +0000
Message-ID: <38520.c379366085@nixpkgs.nixlore.dev>
In-Reply-To: <38520@nixpkgs.nixlore.dev>
References: <38520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38520#issuecomment-379366085
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38520&attempt_id=85972478-a886-45cb-a1a7-42db9b28a6cc)

Attempted: libuv

Partial log (click to expand)
```
 /nix/store/0svz5all13h1lxkfbx5y9vvy6r4cy422-coreutils-8.29/bin/install -c -m 644 libuv.pc '/nix/store/ixj567i8hnbzb1i7mvsl43g2n70szkby-libuv-1.20.0/lib/pkgconfig'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ixj567i8hnbzb1i7mvsl43g2n70szkby-libuv-1.20.0
shrinking /nix/store/ixj567i8hnbzb1i7mvsl43g2n70szkby-libuv-1.20.0/lib/libuv.so.1.0.0
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ixj567i8hnbzb1i7mvsl43g2n70szkby-libuv-1.20.0/lib
patching script interpreter paths in /nix/store/ixj567i8hnbzb1i7mvsl43g2n70szkby-libuv-1.20.0
checking for references to /build in /nix/store/ixj567i8hnbzb1i7mvsl43g2n70szkby-libuv-1.20.0...
/nix/store/ixj567i8hnbzb1i7mvsl43g2n70szkby-libuv-1.20.0
```
