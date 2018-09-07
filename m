From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htslib: 1.7 -> 1.9
Date: Fri, 07 Sep 2018 03:30:07 +0000
Message-ID: <46270.c419311396@nixpkgs.nixlore.dev>
In-Reply-To: <46270@nixpkgs.nixlore.dev>
References: <46270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46270#issuecomment-419311396
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46270&attempt_id=2309c776-73a0-4909-a289-0f457f17888a)

Attempted: htslib

Partial log (click to expand)
```
shrinking /nix/store/a80adzckf07wnrhniyakgn9v9isy3zvq-htslib-1.9/lib/libhts.so.1.9
shrinking /nix/store/a80adzckf07wnrhniyakgn9v9isy3zvq-htslib-1.9/bin/bgzip
shrinking /nix/store/a80adzckf07wnrhniyakgn9v9isy3zvq-htslib-1.9/bin/htsfile
shrinking /nix/store/a80adzckf07wnrhniyakgn9v9isy3zvq-htslib-1.9/bin/tabix
gzipping man pages under /nix/store/a80adzckf07wnrhniyakgn9v9isy3zvq-htslib-1.9/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a80adzckf07wnrhniyakgn9v9isy3zvq-htslib-1.9/lib  /nix/store/a80adzckf07wnrhniyakgn9v9isy3zvq-htslib-1.9/bin
patching script interpreter paths in /nix/store/a80adzckf07wnrhniyakgn9v9isy3zvq-htslib-1.9
checking for references to /build in /nix/store/a80adzckf07wnrhniyakgn9v9isy3zvq-htslib-1.9...
/nix/store/a80adzckf07wnrhniyakgn9v9isy3zvq-htslib-1.9
```
