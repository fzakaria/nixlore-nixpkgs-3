From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-parser: 2.8.0 -> 2.8.1
Date: Mon, 02 Apr 2018 18:24:27 +0000
Message-ID: <38348.c378001628@nixpkgs.nixlore.dev>
In-Reply-To: <38348@nixpkgs.nixlore.dev>
References: <38348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38348#issuecomment-378001628
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38348&attempt_id=182be734-75e4-4dfb-a9cd-dcfade456dab)

Attempted: http-parser

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vlq2vbcjrgmkwcdqfwr9qfq7778jhqgk-http-parser-2.8.1
shrinking /nix/store/vlq2vbcjrgmkwcdqfwr9qfq7778jhqgk-http-parser-2.8.1/lib/libhttp_parser_strict.so
shrinking /nix/store/vlq2vbcjrgmkwcdqfwr9qfq7778jhqgk-http-parser-2.8.1/lib/libhttp_parser.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vlq2vbcjrgmkwcdqfwr9qfq7778jhqgk-http-parser-2.8.1/lib
patching script interpreter paths in /nix/store/vlq2vbcjrgmkwcdqfwr9qfq7778jhqgk-http-parser-2.8.1
checking for references to /build in /nix/store/vlq2vbcjrgmkwcdqfwr9qfq7778jhqgk-http-parser-2.8.1...
/nix/store/vlq2vbcjrgmkwcdqfwr9qfq7778jhqgk-http-parser-2.8.1
```
