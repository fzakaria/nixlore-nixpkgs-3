From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyre: 0.0.8 -> 0.0.10
Date: Sun, 29 Jul 2018 19:23:11 +0000
Message-ID: <44023.c408699591@nixpkgs.nixlore.dev>
In-Reply-To: <44023@nixpkgs.nixlore.dev>
References: <44023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44023#issuecomment-408699591
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44023&attempt_id=66aec610-3285-4512-9b01-fb17d0154e4f)

Attempted: pyre

Partial log (click to expand)
```
 | ARCH_SIXTYFOUR=b:true
-> stderr:
Fatal error: exception (runtime-lib/runtime.ml.E "comparison failed"
  ((switch true) vs (switch false) (Loc src/config/discover.ml:205:15)))
Raised at file "src/configurator.ml", line 511, characters 13-22
Called from file "src/config/discover.ml", line 136, characters 2-1023
make: *** [Makefile:5: default] Error 1
builder for '/nix/store/bm8rl0vw3087prl7ls5ckc7nmaiiag35-ocaml4.06.1-core-0.11.1.drv' failed with exit code 2
cannot build derivation '/nix/store/5y8f3s9pyan905x06d5pjl2is5yzvq69-pyre-0.0.10.drv': 1 dependencies couldn't be built
error: build of '/nix/store/5y8f3s9pyan905x06d5pjl2is5yzvq69-pyre-0.0.10.drv' failed
```
