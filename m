From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libdigidoc, libdigidocpp, qdigidoc updates
Date: Sun, 08 Jul 2018 19:21:46 +0000
Message-ID: <43068.c403310242@nixpkgs.nixlore.dev>
In-Reply-To: <43068@nixpkgs.nixlore.dev>
References: <43068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43068#issuecomment-403310242
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43068&attempt_id=7b75bd7d-93b5-4b12-b391-6c3b4d30d9ec)

Attempted: libdigidoc, libdigidocpp, qdigidoc

Partial log (click to expand)
```
[ 78%] Generating qrc_tr.cpp
[ 78%] Generating ui_SignatureDialog.h
[ 79%] Generating qrc_TSL.cpp
RCC: Error in '/build/qdigidoc/build/client/TSL.qrc': Cannot find file 'EE.xml'
make[2]: *** [client/CMakeFiles/qdigidocclient.dir/build.make:87: client/qrc_TSL.cpp] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:468: client/CMakeFiles/qdigidocclient.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/f1cxpdv2xn5q8vhp7lhrfchwsfxq1zdx-qdigidoc-3.13.6.drv' failed with exit code 2
error: build of '/nix/store/f1cxpdv2xn5q8vhp7lhrfchwsfxq1zdx-qdigidoc-3.13.6.drv' failed
```
