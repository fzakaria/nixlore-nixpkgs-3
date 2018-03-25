From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang R18-20: updates
Date: Sun, 25 Mar 2018 12:01:29 +0000
Message-ID: <37580.c375965124@nixpkgs.nixlore.dev>
In-Reply-To: <37580@nixpkgs.nixlore.dev>
References: <37580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37580#issuecomment-375965124
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37580&attempt_id=5d02744a-e336-49b6-a495-f09dda9326fa)

Attempted: erlangR18, erlangR19, erlangR20

Partial log (click to expand)
```
specs_file=`pwd`/../specs/specs_gl.xml; \
xsltproc --output "../man3/gl.3" --stringparam company "Ericsson AB" --stringparam docgen "/build/source/bootstrap/lib/erl_docgen" --stringparam gendate "$date" --stringparam appname "wx" --stringparam appver "1.8" --stringparam specs_file "$specs_file" --xinclude -path /build/source/bootstrap/lib/erl_docgen/priv/dtd  -path /build/source/bootstrap/lib/erl_docgen/priv/dtd_man_entities /build/source/bootstrap/lib/erl_docgen/priv/xsl/db_man.xsl gl.xml
escript /build/source/bootstrap/lib/erl_docgen/priv/bin/xml_from_edoc.escript -def vsn 1.6.1 -i ../../src -preprocess true -sort_functions false ../../src/gen/wxGraphicsContext.erl
escript /build/source/bootstrap/lib/erl_docgen/priv/bin/xml_from_edoc.escript -def vsn 1.6.1 -i ../../src -preprocess true -sort_functions false ../../src/gen/wxGraphicsFont.erl
escript /build/source/bootstrap/lib/erl_docgen/priv/bin/xml_from_edoc.escript -def vsn 1.6.1 -i ../../src -preprocess true -sort_functions false ../../src/gen/wxGraphicsMatrix.erl
escript /build/source/bootstrap/lib/erl_docgen/priv/bin/xml_from_edoc.escript -def vsn 1.6.1 -i ../../src -preprocess true -sort_functions false ../../src/gen/wxGraphicsObject.erl
escript /build/source/bootstrap/lib/erl_docgen/priv/bin/xml_from_edoc.escript -def vsn 1.6.1 -i ../../src -preprocess true -sort_functions false ../../src/gen/wxGraphicsPath.erl
building of '/nix/store/hd1bggm8rigckm6sygw7f04y46wardm2-erlang-18.3.4.8.drv' timed out after 3600 seconds
building of '/nix/store/mgbd2ssifm2ipmz7b1vnbh0140hr15ic-erlang-19.3.6.6.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/hd1bggm8rigckm6sygw7f04y46wardm2-erlang-18.3.4.8.drv', '/nix/store/mgbd2ssifm2ipmz7b1vnbh0140hr15ic-erlang-19.3.6.6.drv' failed
```
