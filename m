From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libdigidoc, libdigidocpp, qdigidoc updates
Date: Thu, 26 Jul 2018 16:26:46 +0000
Message-ID: <43068.c408155458@nixpkgs.nixlore.dev>
In-Reply-To: <43068@nixpkgs.nixlore.dev>
References: <43068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43068#issuecomment-408155458
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43068&attempt_id=54c115ab-77ba-4cc1-869c-2d36a14ddbf7)

Attempted: libdigidoc, libdigidocpp, qdigidoc

Partial log (click to expand)
```
    Ignored 22 untranslated source text(s)
[ 78%] Generating qrc_TSL.cpp
[ 79%] Generating qrc_tr.cpp
RCC: Error in '/build/qdigidoc/build/client/TSL.qrc': Cannot find file 'EE.xml'
make[2]: *** [client/CMakeFiles/qdigidocclient.dir/build.make:87: client/qrc_TSL.cpp] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:468: client/CMakeFiles/qdigidocclient.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/ib57pk7jjgzpcywypvpw7y58dqr8fz7n-qdigidoc-3.13.6.drv' failed with exit code 2
error: build of '/nix/store/ib57pk7jjgzpcywypvpw7y58dqr8fz7n-qdigidoc-3.13.6.drv' failed
```
