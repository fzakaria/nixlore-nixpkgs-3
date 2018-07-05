From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libdigidoc, libdigidocpp, qdigidoc updates
Date: Thu, 05 Jul 2018 13:01:53 +0000
Message-ID: <43068.c402714259@nixpkgs.nixlore.dev>
In-Reply-To: <43068@nixpkgs.nixlore.dev>
References: <43068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43068#issuecomment-402714259
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43068&attempt_id=409124d5-7c80-4105-86cb-f40efdd66727)

Attempted: libdigidoc, libdigidocpp, qdigidoc

Partial log (click to expand)
```
    Ignored 15 untranslated source text(s)
[ 78%] Generating qrc_tr.cpp
[ 79%] Generating qrc_TSL.cpp
RCC: Error in '/build/qdigidoc/build/client/TSL.qrc': Cannot find file 'EE.xml'
make[2]: *** [client/CMakeFiles/qdigidocclient.dir/build.make:87: client/qrc_TSL.cpp] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:468: client/CMakeFiles/qdigidocclient.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/g51din4c9qs8hwqalacm44js65vg0wx8-qdigidoc-3.13.6.drv' failed with exit code 2
error: build of '/nix/store/g51din4c9qs8hwqalacm44js65vg0wx8-qdigidoc-3.13.6.drv' failed
```
