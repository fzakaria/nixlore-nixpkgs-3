From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-parser: 2.8.0 -> 2.8.1
Date: Mon, 02 Apr 2018 18:42:24 +0000
Message-ID: <38348.c378006692@nixpkgs.nixlore.dev>
In-Reply-To: <38348@nixpkgs.nixlore.dev>
References: <38348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38348#issuecomment-378006692
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38348&attempt_id=ab0349d0-d24b-4431-8cec-81ea3dc6f2f9)

Attempted: http-parser

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/clagjjhhs6f5y34c4jmb3i5gqx637ymh-http-parser-2.8.1
shrinking /nix/store/clagjjhhs6f5y34c4jmb3i5gqx637ymh-http-parser-2.8.1/lib/libhttp_parser.so
shrinking /nix/store/clagjjhhs6f5y34c4jmb3i5gqx637ymh-http-parser-2.8.1/lib/libhttp_parser_strict.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/clagjjhhs6f5y34c4jmb3i5gqx637ymh-http-parser-2.8.1/lib
patching script interpreter paths in /nix/store/clagjjhhs6f5y34c4jmb3i5gqx637ymh-http-parser-2.8.1
checking for references to /build in /nix/store/clagjjhhs6f5y34c4jmb3i5gqx637ymh-http-parser-2.8.1...
/nix/store/clagjjhhs6f5y34c4jmb3i5gqx637ymh-http-parser-2.8.1
```
