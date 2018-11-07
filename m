From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coqPackages.ssreflect: refactor choice of source version
Date: Wed, 07 Nov 2018 08:13:13 +0000
Message-ID: <49780.c436539768@nixpkgs.nixlore.dev>
In-Reply-To: <49780@nixpkgs.nixlore.dev>
References: <49780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49780#issuecomment-436539768
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49780&attempt_id=4d4cc911-fa5c-4e1f-aa4f-5bc5c83ed5ca)

Attempted: coqPackages.ssreflect, coqPackages_8_5.ssreflect

Partial log (click to expand)
```
make[1]: Entering directory '/build/source/mathcomp/ssreflect'
make[1]: Leaving directory '/build/source/mathcomp/ssreflect'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1zg4rdaxlxng4d6dd4pdyxw11w6jf8cx-coq8.8-ssreflect-1.7.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1zg4rdaxlxng4d6dd4pdyxw11w6jf8cx-coq8.8-ssreflect-1.7.0/lib
patching script interpreter paths in /nix/store/1zg4rdaxlxng4d6dd4pdyxw11w6jf8cx-coq8.8-ssreflect-1.7.0
checking for references to /build in /nix/store/1zg4rdaxlxng4d6dd4pdyxw11w6jf8cx-coq8.8-ssreflect-1.7.0...
/nix/store/1zg4rdaxlxng4d6dd4pdyxw11w6jf8cx-coq8.8-ssreflect-1.7.0
/nix/store/hxa3n9s7p6zpkdk26mi816klybxddszz-coq8.5-ssreflect-1.6.1
```
