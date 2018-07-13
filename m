From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bubblewrap: 0.2.1 -> 0.3.0
Date: Fri, 13 Jul 2018 12:47:23 +0000
Message-ID: <43480.c404823415@nixpkgs.nixlore.dev>
In-Reply-To: <43480@nixpkgs.nixlore.dev>
References: <43480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43480#issuecomment-404823415
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43480&attempt_id=baec7b2a-bc1b-4861-9b72-fb5c2402f3bb)

Attempted: bubblewrap

Partial log (click to expand)
```
make[1]: Leaving directory '/build/bubblewrap-0.3.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/drijrbbq2cclz0lr60smnna0fna680mf-bubblewrap-0.3.0
shrinking /nix/store/drijrbbq2cclz0lr60smnna0fna680mf-bubblewrap-0.3.0/bin/bwrap
gzipping man pages under /nix/store/drijrbbq2cclz0lr60smnna0fna680mf-bubblewrap-0.3.0/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/drijrbbq2cclz0lr60smnna0fna680mf-bubblewrap-0.3.0/bin
patching script interpreter paths in /nix/store/drijrbbq2cclz0lr60smnna0fna680mf-bubblewrap-0.3.0
checking for references to /build in /nix/store/drijrbbq2cclz0lr60smnna0fna680mf-bubblewrap-0.3.0...
/nix/store/drijrbbq2cclz0lr60smnna0fna680mf-bubblewrap-0.3.0
```
