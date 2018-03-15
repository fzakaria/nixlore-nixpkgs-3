From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimageio: 1.8.8 -> 1.8.9
Date: Thu, 15 Mar 2018 05:53:35 +0000
Message-ID: <37070.c373268848@nixpkgs.nixlore.dev>
In-Reply-To: <37070@nixpkgs.nixlore.dev>
References: <37070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37070#issuecomment-373268848
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37070&attempt_id=ed403f90-7898-4a17-abc9-2a64c0e09ef3)

Attempted: openimageio

Partial log (click to expand)
```
-- Installing: /build/OpenColorIO-1.0.9/build/ext/dist/include/yaml-cpp/binary.h
-- Installing: /build/OpenColorIO-1.0.9/build/ext/dist/include/yaml-cpp/anchor.h
-- Installing: /build/OpenColorIO-1.0.9/build/ext/dist/include/yaml-cpp/aliasmanager.h
-- Installing: /build/OpenColorIO-1.0.9/build/ext/dist/lib/pkgconfig/yaml-cpp.pc
[ 15%] Completed 'YAML_CPP_LOCAL'
[ 15%] Built target YAML_CPP_LOCAL
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/x131hwamn2n2g5n2ilbwl2hpi0309ixb-opencolorio-1.0.9.drv' failed with exit code 2
cannot build derivation '/nix/store/fmg49zx4rgbpdrq9kc7c7ph4c3ha3wqc-openimageio-1.8.9.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/fmg49zx4rgbpdrq9kc7c7ph4c3ha3wqc-openimageio-1.8.9.drv' failed
```
