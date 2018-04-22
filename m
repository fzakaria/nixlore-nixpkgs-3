From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclib: 20160720 -> 20171002
Date: Sun, 22 Apr 2018 22:18:05 +0000
Message-ID: <39347.c383416762@nixpkgs.nixlore.dev>
In-Reply-To: <39347@nixpkgs.nixlore.dev>
References: <39347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39347#issuecomment-383416762
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39347&attempt_id=03076d5e-db24-4772-860e-f0e210a15d1b)

Attempted: eclib

Partial log (click to expand)
```
shrinking /nix/store/yf3szsxwfxlk3v680adr4gf5vl12vbns-eclib-20171002/bin/reduce_cubics
shrinking /nix/store/yf3szsxwfxlk3v680adr4gf5vl12vbns-eclib-20171002/bin/solve_legendre
shrinking /nix/store/yf3szsxwfxlk3v680adr4gf5vl12vbns-eclib-20171002/bin/solve_conic
shrinking /nix/store/yf3szsxwfxlk3v680adr4gf5vl12vbns-eclib-20171002/lib/libec.so.3.0.9
gzipping man pages under /nix/store/yf3szsxwfxlk3v680adr4gf5vl12vbns-eclib-20171002/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yf3szsxwfxlk3v680adr4gf5vl12vbns-eclib-20171002/lib  /nix/store/yf3szsxwfxlk3v680adr4gf5vl12vbns-eclib-20171002/bin
patching script interpreter paths in /nix/store/yf3szsxwfxlk3v680adr4gf5vl12vbns-eclib-20171002
checking for references to /build in /nix/store/yf3szsxwfxlk3v680adr4gf5vl12vbns-eclib-20171002...
/nix/store/yf3szsxwfxlk3v680adr4gf5vl12vbns-eclib-20171002
```
