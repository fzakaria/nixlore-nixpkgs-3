From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntl: 11.2.1 -> 11.3.0
Date: Sat, 18 Aug 2018 12:27:48 +0000
Message-ID: <45301.c414054650@nixpkgs.nixlore.dev>
In-Reply-To: <45301@nixpkgs.nixlore.dev>
References: <45301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45301#issuecomment-414054650
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45301&attempt_id=664f0991-239d-4a1e-8f52-8382e4a4631e)

Attempted: ntl

Partial log (click to expand)
```
more information, such as the ld(1) and ld.so(8) manual pages.
----------------------------------------------------------------------
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fkxi3mq0khk465n3dyp91kczdrfj254m-ntl-11.3.0
shrinking /nix/store/fkxi3mq0khk465n3dyp91kczdrfj254m-ntl-11.3.0/lib/libntl.so.39.0.0
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fkxi3mq0khk465n3dyp91kczdrfj254m-ntl-11.3.0/lib
patching script interpreter paths in /nix/store/fkxi3mq0khk465n3dyp91kczdrfj254m-ntl-11.3.0
checking for references to /build in /nix/store/fkxi3mq0khk465n3dyp91kczdrfj254m-ntl-11.3.0...
/nix/store/fkxi3mq0khk465n3dyp91kczdrfj254m-ntl-11.3.0
```
