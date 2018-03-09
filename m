From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpg123: 1.25.8 -> 1.25.10
Date: Fri, 09 Mar 2018 16:12:29 +0000
Message-ID: <36623.c371858438@nixpkgs.nixlore.dev>
In-Reply-To: <36623@nixpkgs.nixlore.dev>
References: <36623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36623#issuecomment-371858438
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36623&attempt_id=d3238d2a-5c48-409d-ae9c-0ac54eff2511)

Partial log (click to expand)
```
shrinking /nix/store/sy5qzh3083m1y41y26p07p129c6z76sj-mpg123-1.25.10/lib/mpg123/output_alsa.so
shrinking /nix/store/sy5qzh3083m1y41y26p07p129c6z76sj-mpg123-1.25.10/lib/mpg123/output_dummy.so
shrinking /nix/store/sy5qzh3083m1y41y26p07p129c6z76sj-mpg123-1.25.10/lib/libout123.so.0.2.2
shrinking /nix/store/sy5qzh3083m1y41y26p07p129c6z76sj-mpg123-1.25.10/lib/libmpg123.so.0.44.8
gzipping man pages under /nix/store/sy5qzh3083m1y41y26p07p129c6z76sj-mpg123-1.25.10/share/man/
strip is /nix/store/fib7s4bkwwh54jz3b9yhb3sqmlcdks0n-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/sy5qzh3083m1y41y26p07p129c6z76sj-mpg123-1.25.10/lib  /nix/store/sy5qzh3083m1y41y26p07p129c6z76sj-mpg123-1.25.10/bin
patching script interpreter paths in /nix/store/sy5qzh3083m1y41y26p07p129c6z76sj-mpg123-1.25.10
checking for references to /build in /nix/store/sy5qzh3083m1y41y26p07p129c6z76sj-mpg123-1.25.10...
/nix/store/sy5qzh3083m1y41y26p07p129c6z76sj-mpg123-1.25.10
```
