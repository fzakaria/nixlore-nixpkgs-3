From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc bootstrap binary: 8.2.1 -> 8.2.2
Date: Tue, 20 Nov 2018 00:16:38 +0000
Message-ID: <50808.c440089631@nixpkgs.nixlore.dev>
In-Reply-To: <50808@nixpkgs.nixlore.dev>
References: <50808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50808#issuecomment-440089631
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50808&attempt_id=2c4ce17d-7016-4413-a584-757237682eba)

Attempted: haskell.compiler.ghc822Binary

Partial log (click to expand)
```
gzipping man pages under /nix/store/dpw7c7pwfsvdhjsscr7dfgnd340b5fbc-ghc-8.2.2-binary/share/man/
patching script interpreter paths in /nix/store/dpw7c7pwfsvdhjsscr7dfgnd340b5fbc-ghc-8.2.2-binary
/nix/store/dpw7c7pwfsvdhjsscr7dfgnd340b5fbc-ghc-8.2.2-binary/lib/ghc-8.2.2/bin/ghc-split: interpreter directive changed from "/usr/bin/perl" to "/nix/store/3slr7z6s497z36x3dlkh6g8l7d8jkn6x-perl-5.28.0/bin/perl"
/nix/store/dpw7c7pwfsvdhjsscr7dfgnd340b5fbc-ghc-8.2.2-binary/share/doc/ghc-8.2.2/html/libraries/gen_contents_index: interpreter directive changed from "/bin/sh" to "/nix/store/qnp0bgn3icxrwcnnhz4pcjynxbcnxfv9-bash-4.4-p23/bin/sh"
checking for references to /build/ in /nix/store/dpw7c7pwfsvdhjsscr7dfgnd340b5fbc-ghc-8.2.2-binary...
running install tests
[1 of 1] Compiling Main             ( main.hs, main.o )
Linking main ...
compilation ok
/nix/store/dpw7c7pwfsvdhjsscr7dfgnd340b5fbc-ghc-8.2.2-binary
```
