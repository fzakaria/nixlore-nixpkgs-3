From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages_latest.ocaml: 4.07.0 -> 4.07.1
Date: Thu, 04 Oct 2018 17:54:14 +0000
Message-ID: <47875.c427111698@nixpkgs.nixlore.dev>
In-Reply-To: <47875@nixpkgs.nixlore.dev>
References: <47875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47875#issuecomment-427111698
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47875&attempt_id=34d88419-94cd-4d34-b476-c62a7dddf2c4)

Attempted: ocamlPackages_latest.merlin

Partial log (click to expand)
```
File "src/ocaml/typer/typing/typecore.ml", line 3308, characters 10-22:
Error: The constructor Ignored_bool expects 1 argument(s),
       but is applied here to 0 argument(s)
make[2]: *** [OCamlMakefile:1079: src/ocaml/typer/typing/typecore.cmx] Error 2
make[2]: Leaving directory '/build/source'
make[1]: *** [OCamlMakefile:780: native-code] Error 2
make[1]: Leaving directory '/build/source'
make: *** [Makefile:59: ocamlmerlin-server] Error 2
builder for '/nix/store/llnx9mfna04z6i4s1mx7yh5p8snlqk1r-merlin-3.1.0.drv' failed with exit code 2
error: build of '/nix/store/llnx9mfna04z6i4s1mx7yh5p8snlqk1r-merlin-3.1.0.drv' failed
```
