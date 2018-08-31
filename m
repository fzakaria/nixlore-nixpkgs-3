From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beam-packages: default erlangR19 -> erlangR20
Date: Fri, 31 Aug 2018 21:51:20 +0000
Message-ID: <44640.c417798321@nixpkgs.nixlore.dev>
In-Reply-To: <44640@nixpkgs.nixlore.dev>
References: <44640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44640#issuecomment-417798321
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44640&attempt_id=a6cd0dbc-f0de-4b82-a9f4-e14511ddacae)

Attempted: cuter

Partial log (click to expand)
```
xsltproc --output "../man3/wxGridCellBoolRenderer.3" --stringparam company "Ericsson AB" --stringparam docgen "/build/source/bootstrap/lib/erl_docgen" --stringparam gendate "$date" --stringparam appname "wx" --stringparam appver "1.8" --stringparam specs_file "$specs_file" --xinclude -path /build/source/bootstrap/lib/erl_docgen/priv/dtd  -path /build/source/bootstrap/lib/erl_docgen/priv/dtd_man_entities /build/source/bootstrap/lib/erl_docgen/priv/xsl/db_man.xsl wxGridCellBoolRenderer.xml
date=`date +"%B %e, %Y"`; \
specs_file=`pwd`/../specs/specs_wxGridCellChoiceEditor.xml; \
xsltproc --output "../man3/wxGridCellChoiceEditor.3" --stringparam company "Ericsson AB" --stringparam docgen "/build/source/bootstrap/lib/erl_docgen" --stringparam gendate "$date" --stringparam appname "wx" --stringparam appver "1.8" --stringparam specs_file "$specs_file" --xinclude -path /build/source/bootstrap/lib/erl_docgen/priv/dtd  -path /build/source/bootstrap/lib/erl_docgen/priv/dtd_man_entities /build/source/bootstrap/lib/erl_docgen/priv/xsl/db_man.xsl wxGridCellChoiceEditor.xml
date=`date +"%B %e, %Y"`; \
specs_file=`pwd`/../specs/specs_wxGridCellEditor.xml; \
xsltproc --output "../man3/wxGridCellEditor.3" --stringparam company "Ericsson AB" --stringparam docgen "/build/source/bootstrap/lib/erl_docgen" --stringparam gendate "$date" --stringparam appname "wx" --stringparam appver "1.8" --stringparam specs_file "$specs_file" --xinclude -path /build/source/bootstrap/lib/erl_docgen/priv/dtd  -path /build/source/bootstrap/lib/erl_docgen/priv/dtd_man_entities /build/source/bootstrap/lib/erl_docgen/priv/xsl/db_man.xsl wxGridCellEditor.xml
building of '/nix/store/axfl1nisq17vzv7r5bqnc80xzn01ch5r-erlang-19.3.6.6.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/7i9bw47lvdlskg5s9n76jrdqp2ysibzv-cuter-0.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7i9bw47lvdlskg5s9n76jrdqp2ysibzv-cuter-0.1.drv' failed
```
