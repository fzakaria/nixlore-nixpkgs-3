From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-resolver: 2.1.1 -> 2.2.0
Date: Thu, 29 Mar 2018 23:41:41 +0000
Message-ID: <38089.c377404854@nixpkgs.nixlore.dev>
In-Reply-To: <38089@nixpkgs.nixlore.dev>
References: <38089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38089#issuecomment-377404854
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38089&attempt_id=7e9c9646-5b65-4e9f-94c8-e033e61cac25)

Attempted: knot-resolver

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2fpr2hzspmrnnvmawxd3mv28774rysma-knot-resolver-2.2.0/lib  /nix/store/2fpr2hzspmrnnvmawxd3mv28774rysma-knot-resolver-2.2.0/sbin
patching script interpreter paths in /nix/store/2fpr2hzspmrnnvmawxd3mv28774rysma-knot-resolver-2.2.0
checking for references to /build in /nix/store/2fpr2hzspmrnnvmawxd3mv28774rysma-knot-resolver-2.2.0...
moving /nix/store/2fpr2hzspmrnnvmawxd3mv28774rysma-knot-resolver-2.2.0/sbin/* to /nix/store/2fpr2hzspmrnnvmawxd3mv28774rysma-knot-resolver-2.2.0/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/b2mqqy9ky56ckx67rdyyz328yyp40sqw-knot-resolver-2.2.0-dev
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b2mqqy9ky56ckx67rdyyz328yyp40sqw-knot-resolver-2.2.0-dev/lib
patching script interpreter paths in /nix/store/b2mqqy9ky56ckx67rdyyz328yyp40sqw-knot-resolver-2.2.0-dev
checking for references to /build in /nix/store/b2mqqy9ky56ckx67rdyyz328yyp40sqw-knot-resolver-2.2.0-dev...
```
