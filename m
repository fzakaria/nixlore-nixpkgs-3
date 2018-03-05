From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: 2.18.16 -> 2.18.17
Date: Mon, 05 Mar 2018 02:34:29 +0000
Message-ID: <36311.c370293313@nixpkgs.nixlore.dev>
In-Reply-To: <36311@nixpkgs.nixlore.dev>
References: <36311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36311#issuecomment-370293313
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36311&attempt_id=daf964ce-0f89-407f-86d7-e5fa5723af4d)

Partial log (click to expand)
```
[ 86%] Linking CXX executable ../../../output/bin/qgis_filewritertest
[ 86%] Built target qgis_filewritertest
Scanning dependencies of target qgis_authconfigtest_autogen
[ 86%] Automatic MOC for target qgis_authconfigtest
[ 86%] Built target qgis_authconfigtest_autogen
Scanning dependencies of target qgis_authconfigtest
[ 86%] Building CXX object tests/src/core/CMakeFiles/qgis_authconfigtest.dir/testqgsauthconfig.cpp.o
[ 86%] Building CXX object tests/src/core/CMakeFiles/qgis_authconfigtest.dir/qgis_authconfigtest_autogen/mocs_compilation.cpp.o
building of ‘/nix/store/n55i3k8phy968r7bv8prlvs2kdb1k702-qgis-2.18.17.drv’ timed out after 3600 seconds
error: build of ‘/nix/store/n55i3k8phy968r7bv8prlvs2kdb1k702-qgis-2.18.17.drv’ failed
```
