From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libdigidoc, libdigidocpp, qdigidoc updates
Date: Thu, 05 Jul 2018 13:07:02 +0000
Message-ID: <43068.c402715569@nixpkgs.nixlore.dev>
In-Reply-To: <43068@nixpkgs.nixlore.dev>
References: <43068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43068#issuecomment-402715569
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43068&attempt_id=c402651c-3bdc-47e4-b52b-2fd28516487d)

Attempted: libdigidoc, libdigidocpp, qdigidoc

Partial log (click to expand)
```
    Ignored 22 untranslated source text(s)
[ 72%] Generating qrc_images.cpp
[ 73%] Generating qrc_tr.cpp
[ 75%] Generating qrc_TSL.cpp
RCC: Error in '/build/qdigidoc/build/client/TSL.qrc': Cannot find file 'EE.xml'
make[2]: *** [client/CMakeFiles/qdigidocclient.dir/build.make:87: client/qrc_TSL.cpp] Error 1
make[1]: *** [CMakeFiles/Makefile2:468: client/CMakeFiles/qdigidocclient.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/phnqjkz66s6ki33zrhfsxwazxni8fpfj-qdigidoc-3.13.6.drv' failed with exit code 2
error: build of '/nix/store/phnqjkz66s6ki33zrhfsxwazxni8fpfj-qdigidoc-3.13.6.drv' failed
```
