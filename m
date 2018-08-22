From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wt: 3.3.10 -> 3.3.11, 4.0.3 -> 4.0.4
Date: Wed, 22 Aug 2018 22:45:30 +0000
Message-ID: <45491.c415207947@nixpkgs.nixlore.dev>
In-Reply-To: <45491@nixpkgs.nixlore.dev>
References: <45491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45491#issuecomment-415207947
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45491&attempt_id=c9dc0553-79cb-4b02-ba71-67faf6525dae)

Attempted: wt3

Partial log (click to expand)
```
make[3]: *** [../gen/make.rules:112: ../temp/boot/jrd/gds.o] Error 1
make[3]: Leaving directory '/build/Firebird-2.5.7.27050-0/gen'
make[2]: *** [Makefile:233: gpre_boot] Error 2
make[2]: Leaving directory '/build/Firebird-2.5.7.27050-0/gen'
make[1]: *** [Makefile:227: ../gen/firebird/bin/gpre_static] Error 2
make[1]: Leaving directory '/build/Firebird-2.5.7.27050-0/gen'
make: *** [Makefile:6: firebird] Error 2
builder for '/nix/store/bzivcvh2hnafmqga4x0ifz1hwvv8wqw1-firebird-2.5.7.27050-0.drv' failed with exit code 2
cannot build derivation '/nix/store/s81kqwhw5d903hsgmf2i0l2mxay3yj4c-wt-3.3.11.drv': 1 dependencies couldn't be built
error: build of '/nix/store/s81kqwhw5d903hsgmf2i0l2mxay3yj4c-wt-3.3.11.drv' failed
```
