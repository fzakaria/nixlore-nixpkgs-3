From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Build QGIS and dependencies on darwin
Date: Tue, 13 Mar 2018 11:21:13 +0000
Message-ID: <36902.c372632095@nixpkgs.nixlore.dev>
In-Reply-To: <36902@nixpkgs.nixlore.dev>
References: <36902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36902#issuecomment-372632095
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36902&attempt_id=191b09a9-67e8-411c-bad5-ebc1d8760b49)

Attempted: grass, qgis

Partial log (click to expand)
```
1 warning generated.
[ 49%] Building CXX object src/providers/wms/CMakeFiles/wmsprovider_a.dir/qgswmtsdimensions.cpp.o
[ 49%] Building CXX object src/providers/wms/CMakeFiles/wmsprovider_a.dir/qgsxyzconnection.cpp.o
[ 49%] Building CXX object src/providers/wms/CMakeFiles/wmsprovider_a.dir/moc_qgswmscapabilities.cxx.o
[ 49%] Building CXX object src/providers/wms/CMakeFiles/wmsprovider_a.dir/moc_qgswmsprovider.cxx.o
[ 49%] Building CXX object src/providers/wms/CMakeFiles/wmsprovider_a.dir/moc_qgswmssourceselect.cxx.o
[ 49%] Building CXX object src/providers/wms/CMakeFiles/wmsprovider_a.dir/moc_qgswmsconnection.cxx.o
[ 49%] Building CXX object src/providers/wms/CMakeFiles/wmsprovider_a.dir/moc_qgswmsdataitems.cxx.o
building of '/nix/store/gm535ymqawka4hsxpf7n95zc4p2ljwc9-qgis-2.18.16.drv' timed out after 1800 seconds
error: build of '/nix/store/gm535ymqawka4hsxpf7n95zc4p2ljwc9-qgis-2.18.16.drv' failed
```
