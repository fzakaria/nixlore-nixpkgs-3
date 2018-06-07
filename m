From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openblas: remove patch that's no longer needed (PR merged)
Date: Thu, 07 Jun 2018 18:01:52 +0000
Message-ID: <41639.c395511638@nixpkgs.nixlore.dev>
In-Reply-To: <41639@nixpkgs.nixlore.dev>
References: <41639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41639#issuecomment-395511638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41639&attempt_id=07d9c93c-05d0-4eab-b5ee-72dea704607d)

Attempted: openblas

Partial log (click to expand)
```
Generating OpenBLASConfigVersion.cmake in /nix/store/pdv4gjsd4b5nlkh1k82xg0v8x3nww3kq-openblas-0.3.0/lib/cmake/openblas
Install OK!
make[1]: Leaving directory '/build/OpenBLAS-0.3.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pdv4gjsd4b5nlkh1k82xg0v8x3nww3kq-openblas-0.3.0
shrinking /nix/store/pdv4gjsd4b5nlkh1k82xg0v8x3nww3kq-openblas-0.3.0/lib/libopenblasp-r0.3.0.dev.so
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pdv4gjsd4b5nlkh1k82xg0v8x3nww3kq-openblas-0.3.0/lib  /nix/store/pdv4gjsd4b5nlkh1k82xg0v8x3nww3kq-openblas-0.3.0/bin
patching script interpreter paths in /nix/store/pdv4gjsd4b5nlkh1k82xg0v8x3nww3kq-openblas-0.3.0
checking for references to /build in /nix/store/pdv4gjsd4b5nlkh1k82xg0v8x3nww3kq-openblas-0.3.0...
```
