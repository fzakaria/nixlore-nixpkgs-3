From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: refactor to fix build on aarch64
Date: Sat, 01 Sep 2018 18:24:02 +0000
Message-ID: <45906.c417878266@nixpkgs.nixlore.dev>
In-Reply-To: <45906@nixpkgs.nixlore.dev>
References: <45906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45906#issuecomment-417878266
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45906&attempt_id=fb6bccec-3a26-44e9-a1fa-b259d94291f1)

Attempted: krita

Partial log (click to expand)
```
[ 56%] Generating ui_kis_wdg_options_tiff.h
Scanning dependencies of target kritaasccdl
[ 56%] Building CXX object plugins/filters/unsharp/CMakeFiles/kritaunsharpfilter.dir/unsharp.cpp.o
[ 56%] Building CXX object plugins/filters/threshold/CMakeFiles/kritathreshold.dir/threshold.cpp.o
Scanning dependencies of target kritacolorgenerator
[ 56%] Building CXX object plugins/filters/asccdl/CMakeFiles/kritaasccdl.dir/kis_asccdl_filter.cpp.o
[ 56%] Building CXX object plugins/generators/solid/CMakeFiles/kritacolorgenerator.dir/colorgenerator.cpp.o
Scanning dependencies of target kritaphongbumpmap
building of '/nix/store/jqn80hrs49vvgngcl3ji896if1lw1h8q-krita-4.1.1.drv' timed out after 3600 seconds
error: build of '/nix/store/jqn80hrs49vvgngcl3ji896if1lw1h8q-krita-4.1.1.drv' failed
```
