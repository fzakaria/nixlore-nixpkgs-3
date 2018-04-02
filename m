From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-parser: 2.8.0 -> 2.8.1
Date: Mon, 02 Apr 2018 18:24:11 +0000
Message-ID: <38348.c378001564@nixpkgs.nixlore.dev>
In-Reply-To: <38348@nixpkgs.nixlore.dev>
References: <38348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38348#issuecomment-378001564
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38348&attempt_id=d9a181f9-4591-40ff-9efd-60e9f53714e2)

Attempted: http-parser

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m24falhha457ms0my9cvph94v7bhhxr8-http-parser-2.8.1
shrinking /nix/store/m24falhha457ms0my9cvph94v7bhhxr8-http-parser-2.8.1/lib/libhttp_parser.so
shrinking /nix/store/m24falhha457ms0my9cvph94v7bhhxr8-http-parser-2.8.1/lib/libhttp_parser_strict.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/m24falhha457ms0my9cvph94v7bhhxr8-http-parser-2.8.1/lib
patching script interpreter paths in /nix/store/m24falhha457ms0my9cvph94v7bhhxr8-http-parser-2.8.1
checking for references to /build in /nix/store/m24falhha457ms0my9cvph94v7bhhxr8-http-parser-2.8.1...
/nix/store/m24falhha457ms0my9cvph94v7bhhxr8-http-parser-2.8.1
```
