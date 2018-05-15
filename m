From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Fix build and setup hook
Date: Tue, 15 May 2018 20:40:36 +0000
Message-ID: <40566.c389305973@nixpkgs.nixlore.dev>
In-Reply-To: <40566@nixpkgs.nixlore.dev>
References: <40566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40566#issuecomment-389305973
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40566&attempt_id=4dda5d8f-3fa7-482c-ab5e-d0a33234db8c)

Attempted: cmake

Partial log (click to expand)
```
shrinking /nix/store/hvcgwlr2750q84y61cg5xxvnia00fzdg-cmake-3.10.2/bin/cpack
shrinking /nix/store/hvcgwlr2750q84y61cg5xxvnia00fzdg-cmake-3.10.2/bin/ctest
shrinking /nix/store/hvcgwlr2750q84y61cg5xxvnia00fzdg-cmake-3.10.2/bin/cmake
strip is /nix/store/k4w0i2ja8g2xxgx46i8h5m4bzcf6g9pj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hvcgwlr2750q84y61cg5xxvnia00fzdg-cmake-3.10.2/bin
patching script interpreter paths in /nix/store/hvcgwlr2750q84y61cg5xxvnia00fzdg-cmake-3.10.2
/nix/store/hvcgwlr2750q84y61cg5xxvnia00fzdg-cmake-3.10.2/share/cmake-3.10/Modules/CPack.STGZ_Header.sh.in: interpreter directive changed from "/bin/sh" to "/nix/store/sqwh83zs10jg65a15dbb6lg720rb85yw-bash-4.4-p19/bin/sh"
/nix/store/hvcgwlr2750q84y61cg5xxvnia00fzdg-cmake-3.10.2/share/cmake-3.10/Modules/Squish4RunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/sqwh83zs10jg65a15dbb6lg720rb85yw-bash-4.4-p19/bin/sh"
/nix/store/hvcgwlr2750q84y61cg5xxvnia00fzdg-cmake-3.10.2/share/cmake-3.10/Modules/SquishRunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/sqwh83zs10jg65a15dbb6lg720rb85yw-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/hvcgwlr2750q84y61cg5xxvnia00fzdg-cmake-3.10.2...
```
