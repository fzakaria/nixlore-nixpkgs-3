From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elixir: 1.7.0 -> 1.7.2
Date: Mon, 06 Aug 2018 18:46:12 +0000
Message-ID: <44534.c410812175@nixpkgs.nixlore.dev>
In-Reply-To: <44534@nixpkgs.nixlore.dev>
References: <44534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44534#issuecomment-410812175
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44534&attempt_id=c6ed4c8a-8a05-4bd9-93bd-8702e33e0cc5)

Attempted: beam.packages.erlang.elixir_1_7

Partial log (click to expand)
```
make[4]: Entering directory '/build/source/lib/hipe/misc'
/nix/store/ssr9dhrp11h4lnr35p05bbqc1ln5004d-coreutils-8.29/bin/install -c -d "/nix/store/jskcx8dg6qvf13blbjnik1pgfg20b2si-erlang-19.3.6.6/lib/erlang/lib/hipe-3.15.4/misc"
/nix/store/ssr9dhrp11h4lnr35p05bbqc1ln5004d-coreutils-8.29/bin/install -c -m 644 hipe_consttab.erl hipe_gensym.erl hipe_sdi.hrl "/nix/store/jskcx8dg6qvf13blbjnik1pgfg20b2si-erlang-19.3.6.6/lib/erlang/lib/hipe-3.15.4/misc"
/nix/store/ssr9dhrp11h4lnr35p05bbqc1ln5004d-coreutils-8.29/bin/install -c -d "/nix/store/jskcx8dg6qvf13blbjnik1pgfg20b2si-erlang-19.3.6.6/lib/erlang/lib/hipe-3.15.4/ebin"
/nix/store/ssr9dhrp11h4lnr35p05bbqc1ln5004d-coreutils-8.29/bin/install -c -m 644 ../ebin/hipe_consttab.beam ../ebin/hipe_gensym.beam "/nix/store/jskcx8dg6qvf13blbjnik1pgfg20b2si-erlang-19.3.6.6/lib/erlang/lib/hipe-3.15.4/ebin"
make[4]: Leaving directory '/build/source/lib/hipe/misc'
building of '/nix/store/k93s0zpgkzvdviwa9g0457sg148jjl9y-erlang-19.3.6.6.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/cdfvqp3hlbh5g4pzh5wzrr2vc1cs9gp0-rebar-2.5.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ck778rgnnf0f31gqg9dvfld04zshdg98-elixir-1.7.2.drv': 2 dependencies couldn't be built
error: build of '/nix/store/ck778rgnnf0f31gqg9dvfld04zshdg98-elixir-1.7.2.drv' failed
```
