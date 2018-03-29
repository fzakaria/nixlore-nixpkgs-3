From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimageio: 1.8.8 -> 1.8.9
Date: Thu, 29 Mar 2018 20:07:27 +0000
Message-ID: <38069.c377356490@nixpkgs.nixlore.dev>
In-Reply-To: <38069@nixpkgs.nixlore.dev>
References: <38069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38069#issuecomment-377356490
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38069&attempt_id=c3f21953-713c-4156-9fe5-264506dd7ae5)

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
builder for '/nix/store/8dh8pa07c85q4k93m0i2jgmq9m05ryiy-opencolorio-1.0.9.drv' failed with exit code 2
cannot build derivation '/nix/store/p38flfyx7jijkrm3cr93qkhz1m12izic-openimageio-1.8.9.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/p38flfyx7jijkrm3cr93qkhz1m12izic-openimageio-1.8.9.drv' failed
```
