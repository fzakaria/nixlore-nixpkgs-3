From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: 20.1.7 -> 20.2.2
Date: Sat, 16 Dec 2017 13:36:14 +0000
Message-ID: <32722.r83974930@nixpkgs.nixlore.dev>
In-Reply-To: <32722@nixpkgs.nixlore.dev>
References: <32722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32722#pullrequestreview-83974930
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
escript /tmp/nix-build-erlang-20.2.1.drv-0/source/bootstrap/lib/erl_docgen/priv/bin/specs_gen.escript -I../../include -I../../../kernel/include -o../specs/ ../../src/gen_statem.erl
date=`date +"%B %e, %Y"`; \
specs_file=`pwd`/../specs/specs_gen_statem.xml; \
xsltproc --output "../man3/gen_statem.3" --stringparam company "Ericsson AB" --stringparam docgen "/tmp/nix-build-erlang-20.2.1.drv-0/source/bootstrap/lib/erl_docgen" --stringparam gendate "$date" --stringparam appname "stdlib" --stringparam appver "3.4.3" --stringparam specs_file "$specs_file" --xinclude -path /tmp/nix-build-erlang-20.2.1.drv-0/source/bootstrap/lib/erl_docgen/priv/dtd  -path /tmp/nix-build-erlang-20.2.1.drv-0/source/bootstrap/lib/erl_docgen/priv/dtd_man_entities /tmp/nix-build-erlang-20.2.1.drv-0/source/bootstrap/lib/erl_docgen/priv/xsl/db_man.xsl gen_statem.xml
escript /tmp/nix-build-erlang-20.2.1.drv-0/source/bootstrap/lib/erl_docgen/priv/bin/specs_gen.escript -I../../include -I../../../kernel/include -o../specs/ ../../src/io.erl
date=`date +"%B %e, %Y"`; \
specs_file=`pwd`/../specs/specs_io.xml; \
xsltproc --output "../man3/io.3" --stringparam company "Ericsson AB" --stringparam docgen "/tmp/nix-build-erlang-20.2.1.drv-0/source/bootstrap/lib/erl_docgen" --stringparam gendate "$date" --stringparam appname "stdlib" --stringparam appver "3.4.3" --stringparam specs_file "$specs_file" --xinclude -path /tmp/nix-build-erlang-20.2.1.drv-0/source/bootstrap/lib/erl_docgen/priv/dtd  -path /tmp/nix-build-erlang-20.2.1.drv-0/source/bootstrap/lib/erl_docgen/priv/dtd_man_entities /tmp/nix-build-erlang-20.2.1.drv-0/source/bootstrap/lib/erl_docgen/priv/xsl/db_man.xsl io.xml
building of ‘/nix/store/cnwa2l5nrcp4daadil23ia51f7l8qjf8-erlang-20.2.1.drv’ timed out after 1800 seconds
error: build of ‘/nix/store/cnwa2l5nrcp4daadil23ia51f7l8qjf8-erlang-20.2.1.drv’ failed
```
