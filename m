From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnumake3: remove
Date: Wed, 11 Apr 2018 21:52:01 +0000
Message-ID: <37658.c380607445@nixpkgs.nixlore.dev>
In-Reply-To: <37658@nixpkgs.nixlore.dev>
References: <37658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37658#issuecomment-380607445
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37658&attempt_id=a42defb7-5931-4719-8e2a-03aef1886d22)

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
cannot build derivation '/nix/store/1kpkx2crsb3d07yxi6hjjcr6glzd6q7j-coq2html-20170720.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/1kpkx2crsb3d07yxi6hjjcr6glzd6q7j-coq2html-20170720.drv', '/nix/store/7p3shgs6prwcld9qdpvzpyhhvqqj5c8c-lensfun-0.3.2.drv', '/nix/store/jp5pq7vkwkfya67vgmkainwlq2kd9rcb-coq-8.3pl4.drv' failed
```
