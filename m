From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimageio: 1.8.8 -> 1.8.9
Date: Mon, 26 Mar 2018 02:53:14 +0000
Message-ID: <37837.c376032158@nixpkgs.nixlore.dev>
In-Reply-To: <37837@nixpkgs.nixlore.dev>
References: <37837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37837#issuecomment-376032158
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37837&attempt_id=23cfab4e-8672-414f-b8fe-375edc9c2d9e)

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
builder for '/nix/store/rhwd98bjcrxp29klyv95k0p58i5qgkmx-opencolorio-1.0.9.drv' failed with exit code 2
cannot build derivation '/nix/store/rr7bd9izgfdf7m00vpg2rafah3nd0sly-openimageio-1.8.9.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/rr7bd9izgfdf7m00vpg2rafah3nd0sly-openimageio-1.8.9.drv' failed
```
