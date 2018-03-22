From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnumake3: remove
Date: Thu, 22 Mar 2018 21:24:16 +0000
Message-ID: <37658.c375462272@nixpkgs.nixlore.dev>
In-Reply-To: <37658@nixpkgs.nixlore.dev>
References: <37658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37658#issuecomment-375462272
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37658&attempt_id=ade57fd7-ff0c-44e4-b0e7-9b899cc11a2e)

Attempted: coq2html, coq_8_3, lensfun, ngrep

Partial log (click to expand)
```
make[2]: Leaving directory '/build/ocaml-3.12.1'
make[1]: *** [Makefile:253: opt-core] Error 2
make[1]: Leaving directory '/build/ocaml-3.12.1'
make: *** [Makefile:143: world.opt] Error 2
builder for '/nix/store/w1pc31rv8zvxm9yxcq3ds3a9j8bs24jg-ocaml-3.12.1.drv' failed with exit code 2
cannot build derivation '/nix/store/l7gpz92dhzw4pbqjdvqa7z0v3bagwphq-camlp5_transitional-7.05.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2lndl41fzkdsdcjq15vhhixdbh26vwm2-ocaml-findlib-1.7.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/j6nkw4ahi6swrh1fhj32d4vgjfpkvsg1-lablgtk-2.14.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8s72qk96yrmb2cll32p4y8nd9fm3clyb-coq-8.3pl4.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/8s72qk96yrmb2cll32p4y8nd9fm3clyb-coq-8.3pl4.drv', '/nix/store/hblbs8yb75vjlv41mbcff6yhv6kni67f-lensfun-0.3.2.drv' failed
```
