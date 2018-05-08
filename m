From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init bulletml and rrootage
Date: Tue, 08 May 2018 07:44:21 +0000
Message-ID: <35482.c387314752@nixpkgs.nixlore.dev>
In-Reply-To: <35482@nixpkgs.nixlore.dev>
References: <35482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35482#issuecomment-387314752
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35482&attempt_id=1fc3e195-821b-4555-9e1c-c7e6bf640da1)

Attempted: bulletml, rrootage

Partial log (click to expand)
```
      __ZN12TiXmlComment5ParseEPKc in tinyxmlparser.o
      __ZN16TiXmlDeclaration5ParseEPKc in tinyxmlparser.o
ld: symbol(s) not found for inferred architecture x86_64
make[1]: *** [Makefile:101: xmltest] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-bulletml-0.0.6.drv-0/bulletml/src/tinyxml'
make: *** [Makefile:33: tinyxml/tinyxml.o] Error 2
make: Leaving directory '/private/tmp/nix-build-bulletml-0.0.6.drv-0/bulletml/src'
builder for '/nix/store/06mzb6l7gv5anjjh8d82inw3vv7kflmf-bulletml-0.0.6.drv' failed with exit code 2
cannot build derivation '/nix/store/iyjz9isj0zbjgav96pg0ja3bxnibp6gf-rrootage-0.23a.drv': 1 dependencies couldn't be built
error: build of '/nix/store/06mzb6l7gv5anjjh8d82inw3vv7kflmf-bulletml-0.0.6.drv', '/nix/store/iyjz9isj0zbjgav96pg0ja3bxnibp6gf-rrootage-0.23a.drv' failed
```
