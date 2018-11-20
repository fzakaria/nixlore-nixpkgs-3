From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc bootstrap binary: 8.2.1 -> 8.2.2
Date: Tue, 20 Nov 2018 00:21:36 +0000
Message-ID: <50808.c440090565@nixpkgs.nixlore.dev>
In-Reply-To: <50808@nixpkgs.nixlore.dev>
References: <50808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50808#issuecomment-440090565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50808&attempt_id=64d31376-be3b-4eb9-8089-f93a22d32650)

Attempted: haskell.compiler.ghc822Binary

Partial log (click to expand)
```
/nix/store/vi4352yli8q9rri24xfx07z0ppghbrhv-ghc-8.2.2-binary/lib/ghc-8.2.2/bin/ghc-split: interpreter directive changed from "/usr/bin/perl" to "/nix/store/6qcipin39m3j9gbxqfz2fkpmp3w7mqmi-perl-5.28.0/bin/perl"
checking for references to /build/ in /nix/store/vi4352yli8q9rri24xfx07z0ppghbrhv-ghc-8.2.2-binary...
running install tests
/nix/store/vi4352yli8q9rri24xfx07z0ppghbrhv-ghc-8.2.2-binary/lib/ghc-8.2.2/bin/ghc: /nix/store/9slnwsf9lmd1n68fzqi64i48pi0kfcj3-ncurses-6.1-20181027-abi5-compat/lib/libtinfo.so.5: no version information available (required by /nix/store/vi4352yli8q9rri24xfx07z0ppghbrhv-ghc-8.2.2-binary/lib/ghc-8.2.2/bin/../haskeline-0.7.4.0/libHShaskeline-0.7.4.0-ghc8.2.2.so)
/nix/store/vi4352yli8q9rri24xfx07z0ppghbrhv-ghc-8.2.2-binary/lib/ghc-8.2.2/bin/ghc: /nix/store/9slnwsf9lmd1n68fzqi64i48pi0kfcj3-ncurses-6.1-20181027-abi5-compat/lib/libtinfo.so.5: no version information available (required by /nix/store/vi4352yli8q9rri24xfx07z0ppghbrhv-ghc-8.2.2-binary/lib/ghc-8.2.2/bin/../ghc-8.2.2/libHSghc-8.2.2-ghc8.2.2.so)
/nix/store/vi4352yli8q9rri24xfx07z0ppghbrhv-ghc-8.2.2-binary/lib/ghc-8.2.2/bin/ghc: /nix/store/9slnwsf9lmd1n68fzqi64i48pi0kfcj3-ncurses-6.1-20181027-abi5-compat/lib/libtinfo.so.5: no version information available (required by /nix/store/vi4352yli8q9rri24xfx07z0ppghbrhv-ghc-8.2.2-binary/lib/ghc-8.2.2/bin/../terminfo-0.4.1.0/libHSterminfo-0.4.1.0-ghc8.2.2.so)
[1 of 1] Compiling Main             ( main.hs, main.o )
Linking main ...
compilation ok
/nix/store/vi4352yli8q9rri24xfx07z0ppghbrhv-ghc-8.2.2-binary
```
