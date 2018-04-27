From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: propagate `curl` and `unzip` dependencies
Date: Fri, 27 Apr 2018 19:15:42 +0000
Message-ID: <39619.c385067956@nixpkgs.nixlore.dev>
In-Reply-To: <39619@nixpkgs.nixlore.dev>
References: <39619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39619#issuecomment-385067956
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39619&attempt_id=385fcab1-c7a3-4f02-9a9a-1482f31da2fc)

Attempted: opam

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
cannot build derivation '/nix/store/mmpvgf7qdirfbkcadbw27vrr537xmyc6-opam-1.2.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/mmpvgf7qdirfbkcadbw27vrr537xmyc6-opam-1.2.2.drv' failed
```
