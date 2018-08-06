From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] eureka-editor: Init at 1.21
Date: Mon, 06 Aug 2018 15:51:30 +0000
Message-ID: <44171.c410755891@nixpkgs.nixlore.dev>
In-Reply-To: <44171@nixpkgs.nixlore.dev>
References: <44171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44171#issuecomment-410755891
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44171&attempt_id=a12c4f70-f8a1-418b-8b6e-38f38f28faa1)

Attempted: eureka-editor

Partial log (click to expand)
```
[ 96%] Building CXX object unittests/Support/CMakeFiles/SupportTests.dir/BinaryStreamTest.cpp.o
building of '/nix/store/vff81n3cngba2ff4h19x0m77rb8ad276-llvm-6.0.1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/q0gpscjwykqmra28r3zk05y57jlvh4mn-mesa-noglu-18.1.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8yjsqaqr21zlhc1d3hw5v8762xba1gd9-libGL-1.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xwizpzqsy403mv293sf20pf3llj6a05c-glu-9.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/l6a0vzc0lq7y5a742cn5sg0wac45vd3s-freeglut-3.0.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lvjm0v5bvrjnz8ib5icmjvasmrfyckxv-libGLU-combined.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/sxdi9fjnmss8lrq27jc8bmzn7jkk45qn-fltk-1.3.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/x011zinyms5snhv8wgxkjpxg2gjcppkx-eureka-editor-1.21.drv': 2 dependencies couldn't be built
error: build of '/nix/store/x011zinyms5snhv8wgxkjpxg2gjcppkx-eureka-editor-1.21.drv' failed
```
