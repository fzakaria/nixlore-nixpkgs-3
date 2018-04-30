From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml: default to 4.06 on aarch64 (since 4.05 is broken there)
Date: Mon, 30 Apr 2018 06:43:55 +0000
Message-ID: <39706.c385322873@nixpkgs.nixlore.dev>
In-Reply-To: <39706@nixpkgs.nixlore.dev>
References: <39706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39706#issuecomment-385322873
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39706&attempt_id=5aca9824-b10e-4f3f-b736-21251198c009)

Attempted: ocaml

Partial log (click to expand)
```
Error: Error during linking
make[3]: *** [../Makefile:74: unix.cmxs] Error 2
make[3]: Leaving directory '/build/ocaml-4.04.2/otherlibs/unix'
make[2]: *** [Makefile:680: otherlibrariesopt] Error 2
make[2]: Leaving directory '/build/ocaml-4.04.2'
make[1]: *** [Makefile:187: opt.opt] Error 2
make[1]: Leaving directory '/build/ocaml-4.04.2'
make: *** [Makefile:49: world.opt] Error 2
builder for '/nix/store/ink9f6z9z231c4iwcgkbxnfpij825d8s-ocaml-4.04.2.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/ink9f6z9z231c4iwcgkbxnfpij825d8s-ocaml-4.04.2.drv' failed
```
