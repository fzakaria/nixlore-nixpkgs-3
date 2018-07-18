From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: 4.1.0 -> 4.1.1
Date: Wed, 18 Jul 2018 20:41:18 +0000
Message-ID: <43767.c406067231@nixpkgs.nixlore.dev>
In-Reply-To: <43767@nixpkgs.nixlore.dev>
References: <43767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43767#issuecomment-406067231
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43767&attempt_id=d35a2d5d-1c26-4408-bc9c-c2c281ac6e56)

Attempted: krita

Partial log (click to expand)
```
-- Installing: /build/OpenColorIO-1.0.9/build/ext/dist/include/yaml-cpp/binary.h
-- Installing: /build/OpenColorIO-1.0.9/build/ext/dist/include/yaml-cpp/anchor.h
-- Installing: /build/OpenColorIO-1.0.9/build/ext/dist/include/yaml-cpp/aliasmanager.h
-- Installing: /build/OpenColorIO-1.0.9/build/ext/dist/lib/pkgconfig/yaml-cpp.pc
[ 15%] Completed 'YAML_CPP_LOCAL'
[ 15%] Built target YAML_CPP_LOCAL
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/if5wbny4y3qksfns82ndv97qra6rvjlp-opencolorio-1.0.9.drv' failed with exit code 2
cannot build derivation '/nix/store/f85hnb4rb2i397k2cr3if4wnah75b14h-krita-4.1.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/f85hnb4rb2i397k2cr3if4wnah75b14h-krita-4.1.1.drv' failed
```
