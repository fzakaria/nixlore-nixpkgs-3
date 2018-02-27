From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-parser: 2.7.0 -> 2.8.0
Date: Tue, 27 Feb 2018 04:58:11 +0000
Message-ID: <35731.c368747742@nixpkgs.nixlore.dev>
In-Reply-To: <35731@nixpkgs.nixlore.dev>
References: <35731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35731#issuecomment-368747742
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35731&attempt_id=99269b82-48a8-47fd-97fe-f7fca07b7ad6)

Partial log (click to expand)
```
  CC(target) out/Release/obj.target/test-strict/test.o
  LINK(target) out/Release/test-strict
installing
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zi5ccms41d0g2y6cazb8yyqvib1fyi4q-http-parser-2.8.0/lib
patching script interpreter paths in /nix/store/zi5ccms41d0g2y6cazb8yyqvib1fyi4q-http-parser-2.8.0
/nix/store/zi5ccms41d0g2y6cazb8yyqvib1fyi4q-http-parser-2.8.0/lib/libhttp_parser.dylib: fixing dylib
/nix/store/zi5ccms41d0g2y6cazb8yyqvib1fyi4q-http-parser-2.8.0/lib/libhttp_parser_strict.dylib: fixing dylib
/nix/store/zi5ccms41d0g2y6cazb8yyqvib1fyi4q-http-parser-2.8.0
```
