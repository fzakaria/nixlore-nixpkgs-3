From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-parser: 2.8.0 -> 2.8.1
Date: Mon, 02 Apr 2018 19:37:50 +0000
Message-ID: <38348.c378021226@nixpkgs.nixlore.dev>
In-Reply-To: <38348@nixpkgs.nixlore.dev>
References: <38348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38348#issuecomment-378021226
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38348&attempt_id=6606489b-9f06-41a8-a2fd-a68e877c1069)

Attempted: http-parser

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/43qg3w207vcrmqpm0bjd885l0vvnfcs4-http-parser-2.8.1
shrinking /nix/store/43qg3w207vcrmqpm0bjd885l0vvnfcs4-http-parser-2.8.1/lib/libhttp_parser_strict.so
shrinking /nix/store/43qg3w207vcrmqpm0bjd885l0vvnfcs4-http-parser-2.8.1/lib/libhttp_parser.so
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/43qg3w207vcrmqpm0bjd885l0vvnfcs4-http-parser-2.8.1/lib
patching script interpreter paths in /nix/store/43qg3w207vcrmqpm0bjd885l0vvnfcs4-http-parser-2.8.1
checking for references to /build in /nix/store/43qg3w207vcrmqpm0bjd885l0vvnfcs4-http-parser-2.8.1...
/nix/store/43qg3w207vcrmqpm0bjd885l0vvnfcs4-http-parser-2.8.1
```
