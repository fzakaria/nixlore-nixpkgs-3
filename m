From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sundials: 3.1.2 -> 3.2.0
Date: Wed, 03 Oct 2018 08:49:34 +0000
Message-ID: <47719.c426559196@nixpkgs.nixlore.dev>
In-Reply-To: <47719@nixpkgs.nixlore.dev>
References: <47719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47719#issuecomment-426559196
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47719&attempt_id=53f9846d-35c8-4a51-9b09-66626eea7fbc)

Attempted: sundials

Partial log (click to expand)
```
-- Installing: /nix/store/p3n4h0j725sic45lccf4na6j46cfakgx-sundials-3.2.0/share/examples/sunlinsol/pcg/serial/test_sunlinsol.h
-- Installing: /nix/store/p3n4h0j725sic45lccf4na6j46cfakgx-sundials-3.2.0/share/examples/sunlinsol/pcg/serial/test_sunlinsol.c
-- Installing: /nix/store/p3n4h0j725sic45lccf4na6j46cfakgx-sundials-3.2.0/share/examples/sunlinsol/pcg/serial/sundials_linearsolver.c
-- Installing: /nix/store/p3n4h0j725sic45lccf4na6j46cfakgx-sundials-3.2.0/share/examples/sunlinsol/pcg/serial/sundials_nvector.c
-- Installing: /nix/store/p3n4h0j725sic45lccf4na6j46cfakgx-sundials-3.2.0/share/examples/sunlinsol/pcg/serial/CMakeLists.txt
-- Installing: /nix/store/p3n4h0j725sic45lccf4na6j46cfakgx-sundials-3.2.0/share/examples/sunlinsol/pcg/serial/Makefile
post-installation fixup
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/p3n4h0j725sic45lccf4na6j46cfakgx-sundials-3.2.0/lib
patching script interpreter paths in /nix/store/p3n4h0j725sic45lccf4na6j46cfakgx-sundials-3.2.0
```
