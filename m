From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.findlib: 1.7.3 -> 1.8.0
Date: Sat, 21 Apr 2018 11:49:04 +0000
Message-ID: <39223.c383289136@nixpkgs.nixlore.dev>
In-Reply-To: <39223@nixpkgs.nixlore.dev>
References: <39223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39223#issuecomment-383289136
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39223&attempt_id=897e4170-550a-41d8-aa51-500af5a82fda)

Attempted: ocamlPackages.findlib

Partial log (click to expand)
```
make[3]: *** [../Makefile:74: unix.cmxs] Error 2
make[3]: Leaving directory '/build/ocaml-4.05.0/otherlibs/unix'
make[2]: *** [Makefile:1055: otherlibrariesopt] Error 2
make[2]: Leaving directory '/build/ocaml-4.05.0'
make[1]: *** [Makefile:465: opt.opt] Error 2
make[1]: Leaving directory '/build/ocaml-4.05.0'
make: *** [Makefile:531: world.opt] Error 2
builder for '/nix/store/ajqgdzi3mmwacpk8mzfja0ivpxhdxwsh-ocaml-4.05.0.drv' failed with exit code 2
cannot build derivation '/nix/store/kj6iyj43n9milwq1sa1v6wx9jsvskn27-ocaml-findlib-1.8.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/kj6iyj43n9milwq1sa1v6wx9jsvskn27-ocaml-findlib-1.8.0.drv' failed
```
