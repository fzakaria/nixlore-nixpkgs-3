From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamlib: 1.2.15.3 -> 3.2
Date: Fri, 06 Apr 2018 21:25:37 +0000
Message-ID: <38529.c379385623@nixpkgs.nixlore.dev>
In-Reply-To: <38529@nixpkgs.nixlore.dev>
References: <38529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38529#issuecomment-379385623
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38529&attempt_id=600ad3d2-6e2b-4196-ad12-3f68b49d42fc)

Attempted: hamlib

Partial log (click to expand)
```
shrinking /nix/store/aa53dqx342j0ix0dxhkcmp5sqcjvggnp-hamlib-3.2/lib/libhamlib++.so.2.1.2
shrinking /nix/store/aa53dqx342j0ix0dxhkcmp5sqcjvggnp-hamlib-3.2/lib/tcl/Hamlib/hamlibtcl-3.2.so
shrinking /nix/store/aa53dqx342j0ix0dxhkcmp5sqcjvggnp-hamlib-3.2/lib/python2.7/site-packages/_Hamlib.so
shrinking /nix/store/aa53dqx342j0ix0dxhkcmp5sqcjvggnp-hamlib-3.2/lib/libhamlib.so.2.1.2
shrinking /nix/store/aa53dqx342j0ix0dxhkcmp5sqcjvggnp-hamlib-3.2/lib/perl5/site_perl/5.24.3/x86_64-linux-thread-multi/auto/Hamlib/Hamlib.so
gzipping man pages under /nix/store/aa53dqx342j0ix0dxhkcmp5sqcjvggnp-hamlib-3.2/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/aa53dqx342j0ix0dxhkcmp5sqcjvggnp-hamlib-3.2/lib  /nix/store/aa53dqx342j0ix0dxhkcmp5sqcjvggnp-hamlib-3.2/bin
patching script interpreter paths in /nix/store/aa53dqx342j0ix0dxhkcmp5sqcjvggnp-hamlib-3.2
checking for references to /tmp/nix-build-hamlib-3.2.drv-0 in /nix/store/aa53dqx342j0ix0dxhkcmp5sqcjvggnp-hamlib-3.2...
```
