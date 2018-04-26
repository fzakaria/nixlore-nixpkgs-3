From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ott: 0.27 -> 0.28
Date: Thu, 26 Apr 2018 08:27:05 +0000
Message-ID: <39529.c384556936@nixpkgs.nixlore.dev>
In-Reply-To: <39529@nixpkgs.nixlore.dev>
References: <39529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39529#issuecomment-384556936
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39529&attempt_id=e909ce0f-f736-453b-a1b9-c41d873a8a6f)

Attempted: ott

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
cannot build derivation '/nix/store/5l5n8jxri9bl8b1z3xykvw8vczna6j97-ott-0.28.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/5l5n8jxri9bl8b1z3xykvw8vczna6j97-ott-0.28.drv' failed
```
