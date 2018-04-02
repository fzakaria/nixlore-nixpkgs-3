From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-parser: 2.8.0 -> 2.8.1
Date: Mon, 02 Apr 2018 19:27:55 +0000
Message-ID: <38348.c378018622@nixpkgs.nixlore.dev>
In-Reply-To: <38348@nixpkgs.nixlore.dev>
References: <38348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38348#issuecomment-378018622
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38348&attempt_id=5ecbb265-b4e8-4d4a-a753-0b17547b62fc)

Attempted: http-parser

Partial log (click to expand)
```
  CC(target) out/Release/obj.target/test-strict/test.o
  LINK(target) out/Release/test-strict
installing
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5cz47q3yd2mj92srwn3vhbpirrqhnpj7-http-parser-2.8.1/lib
patching script interpreter paths in /nix/store/5cz47q3yd2mj92srwn3vhbpirrqhnpj7-http-parser-2.8.1
/nix/store/5cz47q3yd2mj92srwn3vhbpirrqhnpj7-http-parser-2.8.1/lib/libhttp_parser_strict.dylib: fixing dylib
/nix/store/5cz47q3yd2mj92srwn3vhbpirrqhnpj7-http-parser-2.8.1/lib/libhttp_parser.dylib: fixing dylib
/nix/store/5cz47q3yd2mj92srwn3vhbpirrqhnpj7-http-parser-2.8.1
```
