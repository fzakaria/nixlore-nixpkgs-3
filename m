From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simpleitk: 1.0.0 -> 1.1.0
Date: Sun, 20 May 2018 20:49:46 +0000
Message-ID: <40832.c390511394@nixpkgs.nixlore.dev>
In-Reply-To: <40832@nixpkgs.nixlore.dev>
References: <40832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40832#issuecomment-390511394
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40832&attempt_id=51791424-6b78-447d-a8d7-77c36e4c0f73)

Attempted: simpleitk

Partial log (click to expand)
```
[ 89%] Building CXX object Code/BasicFilters/src/CMakeFiles/SimpleITK_ITKClassifiers.dir/sitkScalarImageKmeansImageFilter.cxx.o
Scanning dependencies of target SimpleITK_ITKBinaryMathematicalMorphology
[ 89%] Building CXX object Code/BasicFilters/src/CMakeFiles/SimpleITK_ITKBinaryMathematicalMorphology.dir/sitkBinaryClosingByReconstructionImageFilter.cxx.o
[ 90%] Building CXX object Code/BasicFilters/src/CMakeFiles/SimpleITK_ITKThresholding.dir/sitkThresholdImageFilter.cxx.o
[ 90%] Building CXX object Code/BasicFilters/src/CMakeFiles/SimpleITK_ITKThresholding.dir/sitkTriangleThresholdImageFilter.cxx.o
[ 91%] Linking CXX shared library ../../../lib/libSimpleITK_ITKDeconvolution-1.1.dylib
[ 91%] Built target SimpleITK_ITKDeconvolution
[ 91%] Building CXX object Code/BasicFilters/src/CMakeFiles/SimpleITK_ITKThresholding.dir/sitkYenThresholdImageFilter.cxx.o
building of '/nix/store/08nq8sgmrj5lzz7j2jlf6sbnxsm0ypn2-simpleitk-1.1.0.drv' timed out after 1800 seconds
error: build of '/nix/store/08nq8sgmrj5lzz7j2jlf6sbnxsm0ypn2-simpleitk-1.1.0.drv' failed
```
