From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bamf: init
Date: Wed, 11 Jul 2018 17:07:27 +0000
Message-ID: <43370.c404243184@nixpkgs.nixlore.dev>
In-Reply-To: <43370@nixpkgs.nixlore.dev>
References: <43370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43370#issuecomment-404243184
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43370&attempt_id=2258e6d5-bbc0-4ab3-a088-53c103bc55a8)

Attempted: bamf

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ixqfvdsxxxx9x0xfj0pniqxa332kg0mp-bamf-0.5.3-dev
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ixqfvdsxxxx9x0xfj0pniqxa332kg0mp-bamf-0.5.3-dev/lib
patching script interpreter paths in /nix/store/ixqfvdsxxxx9x0xfj0pniqxa332kg0mp-bamf-0.5.3-dev
checking for references to /build in /nix/store/ixqfvdsxxxx9x0xfj0pniqxa332kg0mp-bamf-0.5.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/775i4rx8mh8z0kf0iq02vgcngf7rsmhy-bamf-0.5.3-devdoc
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/775i4rx8mh8z0kf0iq02vgcngf7rsmhy-bamf-0.5.3-devdoc
checking for references to /build in /nix/store/775i4rx8mh8z0kf0iq02vgcngf7rsmhy-bamf-0.5.3-devdoc...
/nix/store/dhg2h4znlz2anpyi7m68pi08g4j4jnsk-bamf-0.5.3
```
