From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-parser: 2.7.0 -> 2.8.0
Date: Tue, 27 Feb 2018 14:59:38 +0000
Message-ID: <35731.c368906106@nixpkgs.nixlore.dev>
In-Reply-To: <35731@nixpkgs.nixlore.dev>
References: <35731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35731#issuecomment-368906106
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35731&attempt_id=33f07746-5f59-4eab-9809-dae0d31e2f16)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/652mygky2vw06dd3617pxiaanin1jl51-http-parser-2.8.0
shrinking /nix/store/652mygky2vw06dd3617pxiaanin1jl51-http-parser-2.8.0/lib/libhttp_parser_strict.so
shrinking /nix/store/652mygky2vw06dd3617pxiaanin1jl51-http-parser-2.8.0/lib/libhttp_parser.so
strip is /nix/store/3l67pallq6xda4rgygnpaj8rhcqvzh6d-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/652mygky2vw06dd3617pxiaanin1jl51-http-parser-2.8.0/lib
patching script interpreter paths in /nix/store/652mygky2vw06dd3617pxiaanin1jl51-http-parser-2.8.0
checking for references to /build in /nix/store/652mygky2vw06dd3617pxiaanin1jl51-http-parser-2.8.0...
/nix/store/652mygky2vw06dd3617pxiaanin1jl51-http-parser-2.8.0
```
