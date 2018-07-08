From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libdigidoc, libdigidocpp, qdigidoc updates
Date: Sun, 08 Jul 2018 19:10:19 +0000
Message-ID: <43068.c403309478@nixpkgs.nixlore.dev>
In-Reply-To: <43068@nixpkgs.nixlore.dev>
References: <43068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43068#issuecomment-403309478
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43068&attempt_id=60212dd8-3d2b-44e9-90ed-9a3e5775cac6)

Attempted: libdigidoc, libdigidocpp, qdigidoc

Partial log (click to expand)
```
    Ignored 22 untranslated source text(s)
[ 72%] Generating qrc_images.cpp
[ 73%] Generating qrc_TSL.cpp
RCC: Error in '/tmp/nix-build-qdigidoc-3.13.6.drv-0/qdigidoc/build/client/TSL.qrc': Cannot find file 'EE.xml'
make[2]: *** [client/CMakeFiles/qdigidocclient.dir/build.make:87: client/qrc_TSL.cpp] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:468: client/CMakeFiles/qdigidocclient.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for ‘/nix/store/iridivhnagxmxmrg8s7zy9xxg4qf3sa0-qdigidoc-3.13.6.drv’ failed with exit code 2
error: build of ‘/nix/store/iridivhnagxmxmrg8s7zy9xxg4qf3sa0-qdigidoc-3.13.6.drv’ failed
```
