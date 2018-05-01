From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclib: 20171002 -> 20171219
Date: Tue, 01 May 2018 00:52:15 +0000
Message-ID: <39779.c385571895@nixpkgs.nixlore.dev>
In-Reply-To: <39779@nixpkgs.nixlore.dev>
References: <39779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39779#issuecomment-385571895
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39779&attempt_id=754c4529-159e-4851-be69-790c4d5caeba)

Attempted: eclib

Partial log (click to expand)
```
shrinking /nix/store/rv8mbmr4yzg3jz1d9g5ax55496pqlj46-eclib-20171219/bin/reduce_cubics
shrinking /nix/store/rv8mbmr4yzg3jz1d9g5ax55496pqlj46-eclib-20171219/bin/solve_legendre
shrinking /nix/store/rv8mbmr4yzg3jz1d9g5ax55496pqlj46-eclib-20171219/bin/solve_conic
shrinking /nix/store/rv8mbmr4yzg3jz1d9g5ax55496pqlj46-eclib-20171219/lib/libec.so.4.0.0
gzipping man pages under /nix/store/rv8mbmr4yzg3jz1d9g5ax55496pqlj46-eclib-20171219/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rv8mbmr4yzg3jz1d9g5ax55496pqlj46-eclib-20171219/lib  /nix/store/rv8mbmr4yzg3jz1d9g5ax55496pqlj46-eclib-20171219/bin
patching script interpreter paths in /nix/store/rv8mbmr4yzg3jz1d9g5ax55496pqlj46-eclib-20171219
checking for references to /build in /nix/store/rv8mbmr4yzg3jz1d9g5ax55496pqlj46-eclib-20171219...
/nix/store/rv8mbmr4yzg3jz1d9g5ax55496pqlj46-eclib-20171219
```
