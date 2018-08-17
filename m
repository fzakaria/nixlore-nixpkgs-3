From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expat: 2.2.5 -> 2.2.6
Date: Fri, 17 Aug 2018 11:00:59 +0000
Message-ID: <45237.c413831318@nixpkgs.nixlore.dev>
In-Reply-To: <45237@nixpkgs.nixlore.dev>
References: <45237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45237#issuecomment-413831318
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45237&attempt_id=b4a9a6e8-a4c8-44fa-b66c-1201b120cb76)

Attempted: expat

Partial log (click to expand)
```
post-installation fixup
Patching '/nix/store/s9hyz5g0yf5sf1lwp6x8yywfis10kbax-expat-2.2.6-dev/lib/pkgconfig/expat.pc' includedir to output /nix/store/s9hyz5g0yf5sf1lwp6x8yywfis10kbax-expat-2.2.6-dev
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/r4f8pym7mx4rysakhsrfmpmakmg6bd5q-expat-2.2.6/lib
patching script interpreter paths in /nix/store/r4f8pym7mx4rysakhsrfmpmakmg6bd5q-expat-2.2.6
gzipping man pages under /nix/store/s9hyz5g0yf5sf1lwp6x8yywfis10kbax-expat-2.2.6-dev/share/man/
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/s9hyz5g0yf5sf1lwp6x8yywfis10kbax-expat-2.2.6-dev/lib  /nix/store/s9hyz5g0yf5sf1lwp6x8yywfis10kbax-expat-2.2.6-dev/bin
patching script interpreter paths in /nix/store/s9hyz5g0yf5sf1lwp6x8yywfis10kbax-expat-2.2.6-dev
/nix/store/r4f8pym7mx4rysakhsrfmpmakmg6bd5q-expat-2.2.6
```
