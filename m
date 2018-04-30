From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbuilder: 1.0+beta17 -> 1.0+beta20
Date: Mon, 30 Apr 2018 16:59:40 +0000
Message-ID: <39726.c385461279@nixpkgs.nixlore.dev>
In-Reply-To: <39726@nixpkgs.nixlore.dev>
References: <39726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39726#issuecomment-385461279
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39726&attempt_id=6a74c2af-0ecf-4ea9-b3fd-842af1d185a0)

Attempted: jbuilder

Partial log (click to expand)
```
make[3]: Leaving directory '/build/ocaml-4.05.0/otherlibs/unix'
make[2]: *** [Makefile:1055: otherlibrariesopt] Error 2
make[2]: Leaving directory '/build/ocaml-4.05.0'
make[1]: *** [Makefile:465: opt.opt] Error 2
make[1]: Leaving directory '/build/ocaml-4.05.0'
make: *** [Makefile:531: world.opt] Error 2
builder for '/nix/store/r215h3gy94wsyc2y21c4qc93i0w3smbq-ocaml-4.05.0.drv' failed with exit code 2
cannot build derivation '/nix/store/903f03lxiv3x3j045lr1dgmgm5bwkffd-opam-1.2.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wjsaf1dldnzbpc64xv8lvdiw673zidkk-jbuilder-1.0+beta20.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/wjsaf1dldnzbpc64xv8lvdiw673zidkk-jbuilder-1.0+beta20.drv' failed
```
