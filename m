From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: 4.0.1 -> 4.0.2
Date: Fri, 11 May 2018 13:12:16 +0000
Message-ID: <40342.c388359284@nixpkgs.nixlore.dev>
In-Reply-To: <40342@nixpkgs.nixlore.dev>
References: <40342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40342#issuecomment-388359284
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40342&attempt_id=608a03bb-cf41-46d7-8530-4c78be535a58)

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
builder for '/nix/store/xs3qykhs8nhxmrvm6n6lwpip687dwisi-opencolorio-1.0.9.drv' failed with exit code 2
cannot build derivation '/nix/store/nh4g0zjyqjnrn1x22gfyy27zmfda9vzc-krita-4.0.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/nh4g0zjyqjnrn1x22gfyy27zmfda9vzc-krita-4.0.2.drv' failed
```
