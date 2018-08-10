From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libdigidoc, libdigidocpp, qdigidoc updates
Date: Fri, 10 Aug 2018 10:17:31 +0000
Message-ID: <43068.c412041489@nixpkgs.nixlore.dev>
In-Reply-To: <43068@nixpkgs.nixlore.dev>
References: <43068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43068#issuecomment-412041489
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43068&attempt_id=db34bcdd-4ce2-4cf8-ad9d-ddffe5a95076)

Attempted: libdigidoc, libdigidocpp, qdigidoc

Partial log (click to expand)
```
    Ignored 15 untranslated source text(s)
[ 78%] Generating ui_SignatureDialog.h
[ 78%] Generating qrc_tr.cpp
[ 79%] Generating qrc_TSL.cpp
RCC: Error in '/build/qdigidoc/build/client/TSL.qrc': Cannot find file 'EE.xml'
make[2]: *** [client/CMakeFiles/qdigidocclient.dir/build.make:87: client/qrc_TSL.cpp] Error 1
make[1]: *** [CMakeFiles/Makefile2:468: client/CMakeFiles/qdigidocclient.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/n56qv9z74sbrdip6rcq11qs4zzsqb2i2-qdigidoc-3.13.6.drv' failed with exit code 2
error: build of '/nix/store/n56qv9z74sbrdip6rcq11qs4zzsqb2i2-qdigidoc-3.13.6.drv' failed
```
