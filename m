From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclib: 20171219 -> 20180710
Date: Fri, 13 Jul 2018 12:02:56 +0000
Message-ID: <43476.c404813276@nixpkgs.nixlore.dev>
In-Reply-To: <43476@nixpkgs.nixlore.dev>
References: <43476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43476#issuecomment-404813276
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43476&attempt_id=3d84faad-5d3c-4d21-8d04-e43642db0b70)

Attempted: eclib

Partial log (click to expand)
```
shrinking /nix/store/y6hqr7r7606ry885nw9xxdbvf30853qj-eclib-20180710/bin/reduce_cubics
shrinking /nix/store/y6hqr7r7606ry885nw9xxdbvf30853qj-eclib-20180710/bin/solve_legendre
shrinking /nix/store/y6hqr7r7606ry885nw9xxdbvf30853qj-eclib-20180710/bin/solve_conic
shrinking /nix/store/y6hqr7r7606ry885nw9xxdbvf30853qj-eclib-20180710/lib/libec.so.4.0.0
gzipping man pages under /nix/store/y6hqr7r7606ry885nw9xxdbvf30853qj-eclib-20180710/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y6hqr7r7606ry885nw9xxdbvf30853qj-eclib-20180710/lib  /nix/store/y6hqr7r7606ry885nw9xxdbvf30853qj-eclib-20180710/bin
patching script interpreter paths in /nix/store/y6hqr7r7606ry885nw9xxdbvf30853qj-eclib-20180710
checking for references to /build in /nix/store/y6hqr7r7606ry885nw9xxdbvf30853qj-eclib-20180710...
/nix/store/y6hqr7r7606ry885nw9xxdbvf30853qj-eclib-20180710
```
