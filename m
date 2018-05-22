From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.imagelib: init at 20171028
Date: Tue, 22 May 2018 06:42:52 +0000
Message-ID: <40910.c390880285@nixpkgs.nixlore.dev>
In-Reply-To: <40910@nixpkgs.nixlore.dev>
References: <40910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40910#issuecomment-390880285
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40910&attempt_id=3345edb2-7190-4fee-bd46-3a5a188d0b40)

Attempted: ocamlPackages.imagelib

Partial log (click to expand)
```
make[2]: *** [../OCamlMakefile:1227: subproj_extlib] Error 2
make[2]: Leaving directory '/build/opam-1.2.2/src_ext'
make[1]: *** [Makefile:39: build] Error 2
make[1]: Leaving directory '/build/opam-1.2.2/src_ext'
make: *** [Makefile:29: lib-ext] Error 2
builder for '/nix/store/dgkcd48n00zkqjandwahf1g19ghvk5sm-opam-1.2.2.drv' failed with exit code 2
cannot build derivation '/nix/store/gcm94q9x5553yj51dx9pvcbzs0i41bij-ocaml4.06.1-topkg-0.9.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s3xdjrxh17nni1wsvpi2k6zj0i1ql2g4-ocaml4.06.1-decompress-0.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/snsrg05xiyzgpchnpzhwwfsgl61g4l68-ocaml4.06.1-imagelib-20171028.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/snsrg05xiyzgpchnpzhwwfsgl61g4l68-ocaml4.06.1-imagelib-20171028.drv' failed
```
