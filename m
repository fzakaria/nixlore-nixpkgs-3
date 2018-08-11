From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] SAGA, SAGA LTS release, dependencies and QGIS SAGA plugin
Date: Sat, 11 Aug 2018 22:31:13 +0000
Message-ID: <39125.c412305601@nixpkgs.nixlore.dev>
In-Reply-To: <39125@nixpkgs.nixlore.dev>
References: <39125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39125#issuecomment-412305601
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39125&attempt_id=75db0bf6-0c51-406e-9fc5-a63e6ca79427)

Attempted: libharu, libiodbc, saga, saga_2_3_2, vigra

Partial log (click to expand)
```
shrinking /nix/store/288vwx4v7cppxix8z8jpgqpajbc77d5d-saga-6.3.0/lib/saga/libsim_ecosystems_hugget.so
shrinking /nix/store/288vwx4v7cppxix8z8jpgqpajbc77d5d-saga-6.3.0/lib/saga/libgrid_calculus.so
shrinking /nix/store/288vwx4v7cppxix8z8jpgqpajbc77d5d-saga-6.3.0/bin/saga_cmd
shrinking /nix/store/288vwx4v7cppxix8z8jpgqpajbc77d5d-saga-6.3.0/bin/saga_gui
gzipping man pages under /nix/store/288vwx4v7cppxix8z8jpgqpajbc77d5d-saga-6.3.0/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/288vwx4v7cppxix8z8jpgqpajbc77d5d-saga-6.3.0/lib  /nix/store/288vwx4v7cppxix8z8jpgqpajbc77d5d-saga-6.3.0/bin
patching script interpreter paths in /nix/store/288vwx4v7cppxix8z8jpgqpajbc77d5d-saga-6.3.0
checking for references to /build in /nix/store/288vwx4v7cppxix8z8jpgqpajbc77d5d-saga-6.3.0...
error: build of '/nix/store/caiyk4am98hlwip7x3xfy7f2766yc6wa-saga-2.3.2.drv' failed
```
