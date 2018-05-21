From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: 4.0.2 -> 4.0.3
Date: Mon, 21 May 2018 01:30:14 +0000
Message-ID: <40854.c390530023@nixpkgs.nixlore.dev>
In-Reply-To: <40854@nixpkgs.nixlore.dev>
References: <40854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40854#issuecomment-390530023
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40854&attempt_id=228edd06-4e3d-463c-921c-0b1de4fba79c)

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
builder for '/nix/store/fpq8rbz13yjwpy3vflnkdmgvy54lgzyp-opencolorio-1.0.9.drv' failed with exit code 2
cannot build derivation '/nix/store/kiwc7sd9a04pbv8b4z7lkshyyniw129c-krita-4.0.3.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/kiwc7sd9a04pbv8b4z7lkshyyniw129c-krita-4.0.3.drv' failed
```
