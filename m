From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elixir: 1.7.0 -> 1.7.2
Date: Mon, 06 Aug 2018 19:46:15 +0000
Message-ID: <44534.c410830506@nixpkgs.nixlore.dev>
In-Reply-To: <44534@nixpkgs.nixlore.dev>
References: <44534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44534#issuecomment-410830506
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44534&attempt_id=f895eb98-2487-4059-9711-8e103ee4462f)

Attempted: beam.packages.erlang.elixir_1_7

Partial log (click to expand)
```
xsltproc --output "../man3/error_logger.3" --stringparam company "Ericsson AB" --stringparam docgen "/build/source/bootstrap/lib/erl_docgen" --stringparam gendate "$date" --stringparam appname "kernel" --stringparam appver "5.2" --stringparam specs_file "$specs_file" --xinclude -path /build/source/bootstrap/lib/erl_docgen/priv/dtd  -path /build/source/bootstrap/lib/erl_docgen/priv/dtd_man_entities /build/source/bootstrap/lib/erl_docgen/priv/xsl/db_man.xsl error_logger.xml
escript /build/source/bootstrap/lib/erl_docgen/priv/bin/specs_gen.escript -I../../include -o../specs/ ../../src/file.erl
date=`date +"%B %e, %Y"`; \
specs_file=`pwd`/../specs/specs_file.xml; \
xsltproc --output "../man3/file.3" --stringparam company "Ericsson AB" --stringparam docgen "/build/source/bootstrap/lib/erl_docgen" --stringparam gendate "$date" --stringparam appname "kernel" --stringparam appver "5.2" --stringparam specs_file "$specs_file" --xinclude -path /build/source/bootstrap/lib/erl_docgen/priv/dtd  -path /build/source/bootstrap/lib/erl_docgen/priv/dtd_man_entities /build/source/bootstrap/lib/erl_docgen/priv/xsl/db_man.xsl file.xml
escript /build/source/bootstrap/lib/erl_docgen/priv/bin/specs_gen.escript -I../../include -o../specs/ ../../src/gen_tcp.erl
building of '/nix/store/k93s0zpgkzvdviwa9g0457sg148jjl9y-erlang-19.3.6.6.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/cdfvqp3hlbh5g4pzh5wzrr2vc1cs9gp0-rebar-2.5.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ck778rgnnf0f31gqg9dvfld04zshdg98-elixir-1.7.2.drv': 2 dependencies couldn't be built
error: build of '/nix/store/ck778rgnnf0f31gqg9dvfld04zshdg98-elixir-1.7.2.drv' failed
```
