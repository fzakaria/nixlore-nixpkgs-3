From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclib: 20171219 -> 20180710
Date: Sun, 15 Jul 2018 10:00:22 +0000
Message-ID: <43563.c405080244@nixpkgs.nixlore.dev>
In-Reply-To: <43563@nixpkgs.nixlore.dev>
References: <43563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43563#issuecomment-405080244
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43563&attempt_id=74cfdf95-8f4c-43cb-8467-9755bd602cc5)

Attempted: eclib

Partial log (click to expand)
```
shrinking /nix/store/ps7rlljyl2v6jl9dm1xswrqg9v5h73gf-eclib-20180710/bin/reduce_cubics
shrinking /nix/store/ps7rlljyl2v6jl9dm1xswrqg9v5h73gf-eclib-20180710/bin/solve_legendre
shrinking /nix/store/ps7rlljyl2v6jl9dm1xswrqg9v5h73gf-eclib-20180710/bin/solve_conic
shrinking /nix/store/ps7rlljyl2v6jl9dm1xswrqg9v5h73gf-eclib-20180710/lib/libec.so.4.0.0
gzipping man pages under /nix/store/ps7rlljyl2v6jl9dm1xswrqg9v5h73gf-eclib-20180710/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ps7rlljyl2v6jl9dm1xswrqg9v5h73gf-eclib-20180710/lib  /nix/store/ps7rlljyl2v6jl9dm1xswrqg9v5h73gf-eclib-20180710/bin
patching script interpreter paths in /nix/store/ps7rlljyl2v6jl9dm1xswrqg9v5h73gf-eclib-20180710
checking for references to /build in /nix/store/ps7rlljyl2v6jl9dm1xswrqg9v5h73gf-eclib-20180710...
/nix/store/ps7rlljyl2v6jl9dm1xswrqg9v5h73gf-eclib-20180710
```
