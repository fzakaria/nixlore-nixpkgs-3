From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.camlp5: 7.03 -> 7.05
Date: Tue, 27 Feb 2018 08:36:59 +0000
Message-ID: <35548.c368787369@nixpkgs.nixlore.dev>
In-Reply-To: <35548@nixpkgs.nixlore.dev>
References: <35548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35548#issuecomment-368787369
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35548&attempt_id=73b0d8d4-b743-49f9-b872-ef2349db8a6b)

Partial log (click to expand)
```
make[3]: *** [../../config/Makefile:24: versdep.cmo] Error 127
make[3]: Leaving directory '/build/source/ocaml_src/lib'
make[2]: *** [Makefile:164: library_cold] Error 2
make[2]: Leaving directory '/build/source'
make[1]: *** [Makefile:35: boot/camlp5] Error 2
make[1]: Leaving directory '/build/source'
make: *** [Makefile:150: world.opt] Error 2
builder for '/nix/store/y57dzhha3nhk7rs3bvdacsmyfz4cr5sa-camlp5_transitional-7.05.drv' failed with exit code 2
builder for '/nix/store/c7i80l4r67b2ybkhws5lvbd14dzamk7d-camlp5-7.05.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/c7i80l4r67b2ybkhws5lvbd14dzamk7d-camlp5-7.05.drv', '/nix/store/y57dzhha3nhk7rs3bvdacsmyfz4cr5sa-camlp5_transitional-7.05.drv' failed
```
