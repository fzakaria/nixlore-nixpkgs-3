From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libdigidoc, libdigidocpp, qdigidoc updates
Date: Sun, 08 Jul 2018 19:07:52 +0000
Message-ID: <43068.c403309336@nixpkgs.nixlore.dev>
In-Reply-To: <43068@nixpkgs.nixlore.dev>
References: <43068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43068#issuecomment-403309336
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43068&attempt_id=293d6ef9-42b5-4895-9f56-829bc8cdeaa6)

Attempted: qdigidoc

Partial log (click to expand)
```
    Ignored 22 untranslated source text(s)
[ 75%] Generating ui_MainWindow.h
RCC: Error in '/build/qdigidoc/build/client/TSL.qrc': Cannot find file 'EE.xml'
make[2]: *** [client/CMakeFiles/qdigidocclient.dir/build.make:87: client/qrc_TSL.cpp] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 76%] Generating ui_MobileDialog.h
make[1]: *** [CMakeFiles/Makefile2:468: client/CMakeFiles/qdigidocclient.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/f1cxpdv2xn5q8vhp7lhrfchwsfxq1zdx-qdigidoc-3.13.6.drv' failed with exit code 2
error: build of '/nix/store/f1cxpdv2xn5q8vhp7lhrfchwsfxq1zdx-qdigidoc-3.13.6.drv' failed
```
