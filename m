From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnumake3: remove
Date: Thu, 12 Apr 2018 15:12:08 +0000
Message-ID: <37658.c380840491@nixpkgs.nixlore.dev>
In-Reply-To: <37658@nixpkgs.nixlore.dev>
References: <37658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37658#issuecomment-380840491
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37658&attempt_id=ab489735-c2c9-4b3c-b5dd-97b95f74ac52)

Attempted: coq2html, coq_8_3, lensfun, ngrep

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
cannot build derivation '/nix/store/ay69pyhagbms7npasfazxcvl5g8m32rp-coq2html-20170720.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/7p3shgs6prwcld9qdpvzpyhhvqqj5c8c-lensfun-0.3.2.drv', '/nix/store/ay69pyhagbms7npasfazxcvl5g8m32rp-coq2html-20170720.drv', '/nix/store/fl12ac610nbm9kspaqnd95qgvlv9y5qz-coq-8.3pl4.drv' failed
```
