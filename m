From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ufraw: fix build
Date: Sun, 11 Mar 2018 17:35:28 +0000
Message-ID: <36814.c372133317@nixpkgs.nixlore.dev>
In-Reply-To: <36814@nixpkgs.nixlore.dev>
References: <36814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36814#issuecomment-372133317
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36814&attempt_id=93ba2293-0519-499d-b156-61637912c08e)

Attempted: ufraw

Partial log (click to expand)
```
make[2]: *** [libs/lensfun/CMakeFiles/lensfun.dir/mod-color-sse2.cpp.o] Error 1
make[2]: *** [libs/lensfun/CMakeFiles/lensfun.dir/mod-coord.cpp.o] Error 1
make[2]: *** [libs/lensfun/CMakeFiles/lensfun.dir/mod-subpix.cpp.o] Error 1
make[2]: *** [libs/lensfun/CMakeFiles/lensfun.dir/modifier.cpp.o] Error 1
make[2]: *** [libs/lensfun/CMakeFiles/lensfun.dir/auxfun.cpp.o] Error 1
make[1]: *** [libs/lensfun/CMakeFiles/lensfun.dir/all] Error 2
make: *** [all] Error 2
builder for '/nix/store/njn035gi1zq48z8690iifp1ljz1lcz8p-lensfun-0.3.2.drv' failed with exit code 2
cannot build derivation '/nix/store/x2zl21527cx16kjx21nrkcibz072sq2g-ufraw-0.22.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/x2zl21527cx16kjx21nrkcibz072sq2g-ufraw-0.22.drv' failed
```
