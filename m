From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyre: 0.0.11 -> 0.0.14
Date: Fri, 21 Sep 2018 13:20:02 +0000
Message-ID: <47116.c423528295@nixpkgs.nixlore.dev>
In-Reply-To: <47116@nixpkgs.nixlore.dev>
References: <47116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47116#issuecomment-423528295
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47116&attempt_id=68079f79-f3ee-4a85-bb07-1840e26c7f5b)

Attempted: pyre

Partial log (click to expand)
```
-> stderr:
Fatal error: exception (runtime-lib/runtime.ml.E "comparison failed"
  ((switch true) vs (switch false) (Loc src/config/discover.ml:205:15)))
Raised at file "src/configurator.ml", line 511, characters 13-22
Called from file "src/config/discover.ml", line 136, characters 2-1023
make: *** [Makefile:5: default] Error 1
builder for '/nix/store/3bp7wmdrgc0hkfp2bipjqffn4s0pd5wr-ocaml4.06.1-core-0.11.2.drv' failed with exit code 2
cannot build derivation '/nix/store/3wscblf2ql7pf6km76d91pkl1p7p64mn-pyre-0.0.14.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qyrbspaymraz90m6ns27kws957h2215x-pyre-check-0.0.14.drv': 1 dependencies couldn't be built
error: build of '/nix/store/qyrbspaymraz90m6ns27kws957h2215x-pyre-check-0.0.14.drv' failed
```
