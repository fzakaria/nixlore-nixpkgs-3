From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.functory: 0.5 -> 0.6
Date: Wed, 06 Jun 2018 20:15:02 +0000
Message-ID: <41596.c395198973@nixpkgs.nixlore.dev>
In-Reply-To: <41596@nixpkgs.nixlore.dev>
References: <41596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41596#issuecomment-395198973
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41596&attempt_id=5a6b55e7-dd1c-4755-b065-339573d6b36c)

Attempted: ocamlPackages.functory, cubicle

Partial log (click to expand)
```
Compiling common/bitv.cmx
File "common/bitv.ml", line 538, characters 29-74:
Warning 3: deprecated: String.set
Use Bytes.set instead.
File "common/bitv.ml", line 538, characters 29-30:
Error: This expression has type string but an expression was expected of type
         bytes
make: *** [Makefile:172: common/bitv.cmx] Error 2
builder for '/nix/store/9bjpalzjarlybacx6p7x3kd74mfxliz9-cubicle-1.1.1.drv' failed with exit code 2
error: build of '/nix/store/9bjpalzjarlybacx6p7x3kd74mfxliz9-cubicle-1.1.1.drv' failed
```
