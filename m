From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: 2.18.16 -> 2.18.17
Date: Mon, 05 Mar 2018 01:34:20 +0000
Message-ID: <36311.c370285734@nixpkgs.nixlore.dev>
In-Reply-To: <36311@nixpkgs.nixlore.dev>
References: <36311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36311#issuecomment-370285734
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36311&attempt_id=749e9b53-e2b1-453a-8bfa-208dab3af9a5)

Partial log (click to expand)
```
[ 88%] Built target qgis_pointlocatortest_autogen
Scanning dependencies of target qgis_pointlocatortest
[ 88%] Building CXX object tests/src/core/CMakeFiles/qgis_pointlocatortest.dir/testqgspointlocator.cpp.o
[ 88%] Building CXX object tests/src/core/CMakeFiles/qgis_pointlocatortest.dir/qgis_pointlocatortest_autogen/mocs_compilation.cpp.o
[ 88%] Linking CXX executable ../../../output/bin/qgis_pointlocatortest
[ 88%] Built target qgis_pointlocatortest
Scanning dependencies of target qgis_contrastenhancementtest_autogen
[ 88%] Automatic MOC for target qgis_contrastenhancementtest
building of ‘/nix/store/n55i3k8phy968r7bv8prlvs2kdb1k702-qgis-2.18.17.drv’ timed out after 3600 seconds
error: build of ‘/nix/store/n55i3k8phy968r7bv8prlvs2kdb1k702-qgis-2.18.17.drv’ failed
```
