From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libdigidoc, libdigidocpp, qdigidoc updates
Date: Thu, 26 Jul 2018 16:08:23 +0000
Message-ID: <43068.c408150026@nixpkgs.nixlore.dev>
In-Reply-To: <43068@nixpkgs.nixlore.dev>
References: <43068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43068#issuecomment-408150026
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43068&attempt_id=63de7027-c597-462f-928d-67f38b163531)

Attempted: qdigidoc

Partial log (click to expand)
```
[ 77%] Generating ui_SignatureDialog.h
[ 77%] Generating ui_SettingsDialog.h
[ 78%] Generating qrc_tr.cpp
[ 79%] Generating qrc_TSL.cpp
RCC: Error in '/build/qdigidoc/build/client/TSL.qrc': Cannot find file 'EE.xml'
make[2]: *** [client/CMakeFiles/qdigidocclient.dir/build.make:87: client/qrc_TSL.cpp] Error 1
make[1]: *** [CMakeFiles/Makefile2:468: client/CMakeFiles/qdigidocclient.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/2wrqz395pyka05ijcll2jv3g32sg8x1a-qdigidoc-3.13.6.drv' failed with exit code 2
error: build of '/nix/store/2wrqz395pyka05ijcll2jv3g32sg8x1a-qdigidoc-3.13.6.drv' failed
```
