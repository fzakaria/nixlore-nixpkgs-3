From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrgcc: 5.4.0 -> 7.3.0
Date: Thu, 22 Mar 2018 18:31:20 +0000
Message-ID: <37633.c375412638@nixpkgs.nixlore.dev>
In-Reply-To: <37633@nixpkgs.nixlore.dev>
References: <37633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37633#issuecomment-375412638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37633&attempt_id=d159536a-0b8d-4847-9568-0c945d6e145e)

Attempted: microscheme, simavr, avrlibc

The following builds were skipped because they don't evaluate on aarch64-linux: avrdudess

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/yyxkrjd14c1092agahcrpkd4505c1cap-simavr-1.5
shrinking /nix/store/yyxkrjd14c1092agahcrpkd4505c1cap-simavr-1.5/bin/simavr
shrinking /nix/store/yyxkrjd14c1092agahcrpkd4505c1cap-simavr-1.5/lib/libsimavr.so.1
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yyxkrjd14c1092agahcrpkd4505c1cap-simavr-1.5/lib  /nix/store/yyxkrjd14c1092agahcrpkd4505c1cap-simavr-1.5/bin
patching script interpreter paths in /nix/store/yyxkrjd14c1092agahcrpkd4505c1cap-simavr-1.5
checking for references to /build in /nix/store/yyxkrjd14c1092agahcrpkd4505c1cap-simavr-1.5...
/nix/store/z7hvhld3aqdbiz8z0nzvn47z726aq1l9-microscheme-0.9.3
/nix/store/yyxkrjd14c1092agahcrpkd4505c1cap-simavr-1.5
/nix/store/vdjj9i7r3jccb0jq2bm2hhilv5nff1x1-avr-libc-2.0.0
```
