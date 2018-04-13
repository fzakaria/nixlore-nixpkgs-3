From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] QGIS and GRASS fixes
Date: Fri, 13 Apr 2018 22:13:36 +0000
Message-ID: <38916.c381273286@nixpkgs.nixlore.dev>
In-Reply-To: <38916@nixpkgs.nixlore.dev>
References: <38916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38916#issuecomment-381273286
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38916&attempt_id=7f3d7d75-a998-4519-b0c9-04c6f3fdcda1)

Attempted: grass, qgis

Partial log (click to expand)
```
2 warnings generated.
[ 49%] Building CXX object src/providers/virtual/CMakeFiles/virtuallayerprovider.dir/qgsvirtuallayerfeatureiterator.cpp.o
[ 49%] Building CXX object src/providers/virtual/CMakeFiles/virtuallayerprovider.dir/qgsvirtuallayerblob.cpp.o
[ 49%] Building CXX object src/providers/virtual/CMakeFiles/virtuallayerprovider.dir/qgsvirtuallayersqlitemodule.cpp.o
[ 49%] Building CXX object src/providers/virtual/CMakeFiles/virtuallayerprovider.dir/qgsvirtuallayersqlitehelper.cpp.o
[ 49%] Building CXX object src/providers/virtual/CMakeFiles/virtuallayerprovider.dir/qgsvirtuallayerqueryparser.cpp.o
[ 50%] Building CXX object src/providers/virtual/CMakeFiles/virtuallayerprovider.dir/qgsvirtuallayersourceselect.cpp.o
[ 50%] Building CXX object src/providers/virtual/CMakeFiles/virtuallayerprovider.dir/qgsembeddedlayerselectdialog.cpp.o
building of '/nix/store/x836lm7mvb5gx8ky4vr2ib64wiz34hvn-qgis-2.18.17.drv' timed out after 1800 seconds
[31;1merror:[0m build of '/nix/store/x836lm7mvb5gx8ky4vr2ib64wiz34hvn-qgis-2.18.17.drv' failed
```
