From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ufraw: fix build
Date: Mon, 12 Mar 2018 23:29:03 +0000
Message-ID: <36814.c372496377@nixpkgs.nixlore.dev>
In-Reply-To: <36814@nixpkgs.nixlore.dev>
References: <36814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36814#issuecomment-372496377
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36814&attempt_id=d39aa82b-3c3e-46d5-b191-6b3721b69675)

Attempted: ufraw

Partial log (click to expand)
```
make[2]: *** [libs/lensfun/CMakeFiles/lensfun.dir/mod-color.cpp.o] Error 1
make[2]: *** [libs/lensfun/CMakeFiles/lensfun.dir/modifier.cpp.o] Error 1
make[2]: *** [libs/lensfun/CMakeFiles/lensfun.dir/mod-coord-sse.cpp.o] Error 1
make[2]: *** [libs/lensfun/CMakeFiles/lensfun.dir/mod-subpix.cpp.o] Error 1
make[2]: *** [libs/lensfun/CMakeFiles/lensfun.dir/auxfun.cpp.o] Error 1
make[1]: *** [libs/lensfun/CMakeFiles/lensfun.dir/all] Error 2
make: *** [all] Error 2
builder for '/nix/store/njn035gi1zq48z8690iifp1ljz1lcz8p-lensfun-0.3.2.drv' failed with exit code 2
cannot build derivation '/nix/store/x2zl21527cx16kjx21nrkcibz072sq2g-ufraw-0.22.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/x2zl21527cx16kjx21nrkcibz072sq2g-ufraw-0.22.drv' failed
```
