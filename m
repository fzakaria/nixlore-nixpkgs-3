From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ams-lv2: use python3
Date: Fri, 03 Aug 2018 16:30:03 +0000
Message-ID: <44412.c410306911@nixpkgs.nixlore.dev>
In-Reply-To: <44412@nixpkgs.nixlore.dev>
References: <44412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44412#issuecomment-410306911
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44412&attempt_id=2fb15fec-be0d-42c7-a24a-1a45fae422e6)

Attempted: ams-lv2

Partial log (click to expand)
```
        {task 281473874608928: cxx analogmemory.cpp -> analogmemory.cpp.71.o}
['g++', '-I/build/source', '-DNDEBUG', '-fshow-column', '-DPLUGIN_CLASS=analogmemory', '-std=c++11', '-DURI_PREFIX="http://github.com/blablack/ams-lv2/"', '-DPLUGIN_URI_SUFFIX="analogmemory"', '-DPLUGIN_HEADER="src/analogmemory.hpp"', '-msse', '-mfpmath=sse', '-ffast-math', '-fPIC', '-I/build/source/build', '-I/build/source', '-I/build/source/build/src', '-I/build/source/src', '-I/nix/store/1qqd314dy5b0b38m2avwh9qvrq2kagia-lv2-1.14.0/include', '-I/nix/store/wlhl85s3inl15f832gvx3j2b1jm5mghc-lvtk-1.2.0/include/lvtk-1', '-I/build/source/build', '-DWAF_CXX_FEATURE_EXTENDED_INITIALIZER_LISTS=1', '-DHAVE_LV2=1', '-DHAVE_LVTK_PLUGIN=1', '../src/analogmemory.cpp', '-c', '-o', '/build/source/build/src/analogmemory.cpp.71.o']
 -> task in 'bitgrinder' failed (exit status 1):
        {task 281473874609208: cxx bitgrinder.cpp -> bitgrinder.cpp.72.o}
['g++', '-I/build/source', '-DNDEBUG', '-fshow-column', '-DPLUGIN_CLASS=bitgrinder', '-std=c++11', '-DURI_PREFIX="http://github.com/blablack/ams-lv2/"', '-DPLUGIN_URI_SUFFIX="bitgrinder"', '-DPLUGIN_HEADER="src/bitgrinder.hpp"', '-msse', '-mfpmath=sse', '-ffast-math', '-fPIC', '-I/build/source/build', '-I/build/source', '-I/build/source/build/src', '-I/build/source/src', '-I/nix/store/1qqd314dy5b0b38m2avwh9qvrq2kagia-lv2-1.14.0/include', '-I/nix/store/wlhl85s3inl15f832gvx3j2b1jm5mghc-lvtk-1.2.0/include/lvtk-1', '-I/build/source/build', '-DWAF_CXX_FEATURE_EXTENDED_INITIALIZER_LISTS=1', '-DHAVE_LV2=1', '-DHAVE_LVTK_PLUGIN=1', '../src/bitgrinder.cpp', '-c', '-o', '/build/source/build/src/bitgrinder.cpp.72.o']
 -> task in 'controltocv' failed (exit status 1):
        {task 281473874609488: cxx controltocv.cpp -> controltocv.cpp.73.o}
['g++', '-I/build/source', '-DNDEBUG', '-fshow-column', '-DPLUGIN_CLASS=controltocv', '-std=c++11', '-DURI_PREFIX="http://github.com/blablack/ams-lv2/"', '-DPLUGIN_URI_SUFFIX="controltocv"', '-DPLUGIN_HEADER="src/controltocv.hpp"', '-msse', '-mfpmath=sse', '-ffast-math', '-fPIC', '-I/build/source/build', '-I/build/source', '-I/build/source/build/src', '-I/build/source/src', '-I/nix/store/1qqd314dy5b0b38m2avwh9qvrq2kagia-lv2-1.14.0/include', '-I/nix/store/wlhl85s3inl15f832gvx3j2b1jm5mghc-lvtk-1.2.0/include/lvtk-1', '-I/build/source/build', '-DWAF_CXX_FEATURE_EXTENDED_INITIALIZER_LISTS=1', '-DHAVE_LV2=1', '-DHAVE_LVTK_PLUGIN=1', '../src/controltocv.cpp', '-c', '-o', '/build/source/build/src/controltocv.cpp.73.o']
builder for '/nix/store/4r3bai44m4n1kjhxy9qrbnj6y1bhfjk8-ams-lv2-1.2.1.drv' failed with exit code 1
error: build of '/nix/store/4r3bai44m4n1kjhxy9qrbnj6y1bhfjk8-ams-lv2-1.2.1.drv' failed
```
