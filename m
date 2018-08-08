From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sundials: 3.1.1 -> 3.1.2
Date: Wed, 08 Aug 2018 07:56:49 +0000
Message-ID: <44679.c411320628@nixpkgs.nixlore.dev>
In-Reply-To: <44679@nixpkgs.nixlore.dev>
References: <44679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44679#issuecomment-411320628
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44679&attempt_id=aedcb798-64ca-4a05-b65b-3051dd744b8a)

Attempted: sundials

Partial log (click to expand)
```
-- Installing: /nix/store/5c8x12hi36s6im8gwybly973jfgpayrv-sundials-3.1.2/share/examples/sunlinsol/pcg/serial/test_sunlinsol.h
-- Installing: /nix/store/5c8x12hi36s6im8gwybly973jfgpayrv-sundials-3.1.2/share/examples/sunlinsol/pcg/serial/test_sunlinsol.c
-- Installing: /nix/store/5c8x12hi36s6im8gwybly973jfgpayrv-sundials-3.1.2/share/examples/sunlinsol/pcg/serial/sundials_linearsolver.c
-- Installing: /nix/store/5c8x12hi36s6im8gwybly973jfgpayrv-sundials-3.1.2/share/examples/sunlinsol/pcg/serial/sundials_nvector.c
-- Installing: /nix/store/5c8x12hi36s6im8gwybly973jfgpayrv-sundials-3.1.2/share/examples/sunlinsol/pcg/serial/CMakeLists.txt
-- Installing: /nix/store/5c8x12hi36s6im8gwybly973jfgpayrv-sundials-3.1.2/share/examples/sunlinsol/pcg/serial/Makefile
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5c8x12hi36s6im8gwybly973jfgpayrv-sundials-3.1.2/lib
patching script interpreter paths in /nix/store/5c8x12hi36s6im8gwybly973jfgpayrv-sundials-3.1.2
```
