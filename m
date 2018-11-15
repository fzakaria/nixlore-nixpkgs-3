From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5-threadsafe: 1.10.3 -> 1.10.4
Date: Thu, 15 Nov 2018 13:33:13 +0000
Message-ID: <50100.c439041229@nixpkgs.nixlore.dev>
In-Reply-To: <50100@nixpkgs.nixlore.dev>
References: <50100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50100#issuecomment-439041229
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50100&attempt_id=c1a6999a-cfe0-4f4b-84f0-4e9e81c67ef7)

Attempted: alembic

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/k7hsycxmpdzkvmjng1mr2f2np45y64gz-alembic-1.7.9
strip is /nix/store/s2azzxwmnjql93c8xwrdhp48xrmki1yz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/k7hsycxmpdzkvmjng1mr2f2np45y64gz-alembic-1.7.9
checking for references to /build in /nix/store/k7hsycxmpdzkvmjng1mr2f2np45y64gz-alembic-1.7.9...
shrinking RPATHs of ELF executables and libraries in /nix/store/qpia14mwil5s6mswm2yv3gbzib357k81-alembic-1.7.9-lib
shrinking /nix/store/qpia14mwil5s6mswm2yv3gbzib357k81-alembic-1.7.9-lib/lib/libAlembic.so.1.7.9
strip is /nix/store/s2azzxwmnjql93c8xwrdhp48xrmki1yz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qpia14mwil5s6mswm2yv3gbzib357k81-alembic-1.7.9-lib/lib
patching script interpreter paths in /nix/store/qpia14mwil5s6mswm2yv3gbzib357k81-alembic-1.7.9-lib
checking for references to /build in /nix/store/qpia14mwil5s6mswm2yv3gbzib357k81-alembic-1.7.9-lib...
```
