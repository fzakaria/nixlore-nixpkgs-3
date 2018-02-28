From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: 2.18.15 -> 2.18.16
Date: Wed, 28 Feb 2018 05:20:22 +0000
Message-ID: <35983.c369124986@nixpkgs.nixlore.dev>
In-Reply-To: <35983@nixpkgs.nixlore.dev>
References: <35983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35983#issuecomment-369124986
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35983&attempt_id=0e1199b3-b063-4d30-bc49-ce91168ffdba)

Partial log (click to expand)
```
[ 88%] Building CXX object tests/src/core/CMakeFiles/qgis_contrastenhancementtest.dir/qgis_contrastenhancementtest_autogen/mocs_compilation.cpp.o
[ 88%] Linking CXX executable ../../../output/bin/qgis_contrastenhancementtest
[ 88%] Built target qgis_contrastenhancementtest
Scanning dependencies of target qgis_rasterlayertest_autogen
[ 88%] Automatic MOC for target qgis_rasterlayertest
[ 88%] Built target qgis_rasterlayertest_autogen
Scanning dependencies of target qgis_rasterlayertest
[ 88%] Building CXX object tests/src/core/CMakeFiles/qgis_rasterlayertest.dir/testqgsrasterlayer.cpp.o
building of ‘/nix/store/9cvy606041ig6d8kvnqsj7qw68dq41h6-qgis-2.18.16.drv’ timed out after 3600 seconds
error: build of ‘/nix/store/9cvy606041ig6d8kvnqsj7qw68dq41h6-qgis-2.18.16.drv’ failed
```
