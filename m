From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: 1.2.2 -> 2.0.0
Date: Fri, 31 Aug 2018 13:23:01 +0000
Message-ID: <45806.c417662479@nixpkgs.nixlore.dev>
In-Reply-To: <45806@nixpkgs.nixlore.dev>
References: <45806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45806#issuecomment-417662479
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45806&attempt_id=396d6cf6-f092-4cd6-9bec-7e6e3082c048)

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
builder for '/nix/store/p1lp5bg6y0cyzxxhg5520lzj74vln086-ocaml-4.05.0.drv' failed with exit code 2
cannot build derivation '/nix/store/b6cp8cf27ryf9nixkr5qss0xh0xqav7k-opam-2.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/b6cp8cf27ryf9nixkr5qss0xh0xqav7k-opam-2.0.0.drv' failed
```
