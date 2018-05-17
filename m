From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix ghc bootstrap on non-nixos nonstd-storepath
Date: Thu, 17 May 2018 17:56:46 +0000
Message-ID: <40691.c389954672@nixpkgs.nixlore.dev>
In-Reply-To: <40691@nixpkgs.nixlore.dev>
References: <40691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40691#issuecomment-389954672
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40691&attempt_id=07388fbc-8f2d-4f60-9a04-6899802a8072)

Attempted: haskell.compiler.ghc7103Binary, haskellPackages.ghc

Partial log (click to expand)
```
/nix/store/9xbkliqfp1b3ngqn455vsg913vjwx5vx-ghc-7.10.3-binary/share/doc/ghc/html/libraries/gen_contents_index: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/9xbkliqfp1b3ngqn455vsg913vjwx5vx-ghc-7.10.3-binary/lib/ghc-7.10.3/ghc-split: interpreter directive changed from "/usr/bin/perl" to "/nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/bin/perl"
head: write error: Broken pipe
checking for references to /build in /nix/store/9xbkliqfp1b3ngqn455vsg913vjwx5vx-ghc-7.10.3-binary...
running install tests
[1 of 1] Compiling Main             ( main.hs, main.o )
Linking main ...
compilation ok
/nix/store/9xbkliqfp1b3ngqn455vsg913vjwx5vx-ghc-7.10.3-binary
/nix/store/3cv3s9lv79qjkqyafbclbk03gz5z813w-ghc-8.2.2
```
