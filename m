From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sks,nixos/sks: Various minor improvements
Date: Sat, 08 Sep 2018 15:31:23 +0000
Message-ID: <46370.c419651402@nixpkgs.nixlore.dev>
In-Reply-To: <46370@nixpkgs.nixlore.dev>
References: <46370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46370#issuecomment-419651402
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46370&attempt_id=f20bde16-c5a5-482d-9cb0-e30ea1936a4d)

Attempted: sks

Partial log (click to expand)
```
make[3]: Leaving directory '/build/ocaml-4.02.3/otherlibs/unix'
make[2]: *** [Makefile:763: otherlibrariesopt] Error 2
make[2]: Leaving directory '/build/ocaml-4.02.3'
make[1]: *** [Makefile:276: opt.opt] Error 2
make[1]: Leaving directory '/build/ocaml-4.02.3'
make: *** [Makefile:143: world.opt] Error 2
builder for '/nix/store/n3hzl09dqr6fdy3i8l6cr25bv0gkjr86-ocaml-4.02.3.drv' failed with exit code 2
cannot build derivation '/nix/store/zwyfqgd1mwywmdmnszr952zjijgzspql-camlp4-4.02+6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6igvn30222qghy4qnmvmnsnlzfvchzcs-sks-1.1.6.drv': 2 dependencies couldn't be built
error: build of '/nix/store/6igvn30222qghy4qnmvmnsnlzfvchzcs-sks-1.1.6.drv' failed
```
