From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir_1_6: 1.6.5 -> 1.6.6
Date: Wed, 22 Aug 2018 23:46:28 +0000
Message-ID: <45488.c415223925@nixpkgs.nixlore.dev>
In-Reply-To: <45488@nixpkgs.nixlore.dev>
References: <45488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45488#issuecomment-415223925
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45488&attempt_id=4007ef66-04ea-4db4-a2fa-dfbfeccb92c7)

Attempted: elixir_1_6

Partial log (click to expand)
```
xsltproc --output "../man3/erl_recomment.3" --stringparam company "Ericsson AB" --stringparam docgen "/build/source/bootstrap/lib/erl_docgen" --stringparam gendate "$date" --stringparam appname "syntax_tools" --stringparam appver "2.1.1" --stringparam specs_file "$specs_file" --xinclude -path /build/source/bootstrap/lib/erl_docgen/priv/dtd  -path /build/source/bootstrap/lib/erl_docgen/priv/dtd_man_entities /build/source/bootstrap/lib/erl_docgen/priv/xsl/db_man.xsl erl_recomment.xml
escript /build/source/bootstrap/lib/erl_docgen/priv/bin/xml_from_edoc.escript /build/source/lib/syntax_tools/src/erl_syntax.erl
escript /build/source/bootstrap/lib/erl_docgen/priv/bin/specs_gen.escript -I../../include -o../specs/ ../../src/erl_syntax.erl
date=`date +"%B %e, %Y"`; \
specs_file=`pwd`/../specs/specs_erl_syntax.xml; \
xsltproc --output "../man3/erl_syntax.3" --stringparam company "Ericsson AB" --stringparam docgen "/build/source/bootstrap/lib/erl_docgen" --stringparam gendate "$date" --stringparam appname "syntax_tools" --stringparam appver "2.1.1" --stringparam specs_file "$specs_file" --xinclude -path /build/source/bootstrap/lib/erl_docgen/priv/dtd  -path /build/source/bootstrap/lib/erl_docgen/priv/dtd_man_entities /build/source/bootstrap/lib/erl_docgen/priv/xsl/db_man.xsl erl_syntax.xml
building of '/nix/store/qgczmic25icjynbnar5rhbr7lrqzgs7z-erlang-19.3.6.6.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/y1rap2p2dhq0wnqs06mz1maalpnym4z2-rebar-2.5.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ad4nyw9vjw9nkxrf4i5w59j329fksj4j-elixir-1.6.6.drv': 2 dependencies couldn't be built
error: build of '/nix/store/ad4nyw9vjw9nkxrf4i5w59j329fksj4j-elixir-1.6.6.drv' failed
```
