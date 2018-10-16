From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cquery: 2018-08-08 -> 2018-10-14 (llvm6 -> llvm7)
Date: Tue, 16 Oct 2018 17:53:19 +0000
Message-ID: <48580.c430334322@nixpkgs.nixlore.dev>
In-Reply-To: <48580@nixpkgs.nixlore.dev>
References: <48580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48580#issuecomment-430334322
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48580&attempt_id=38f53bd4-45c4-4749-82b0-ffd3a0e07b64)

Attempted: cquery

Partial log (click to expand)
```
make[2]: *** [src/CMakeFiles/cxxabi_objects.dir/build.make:271: src/CMakeFiles/cxxabi_objects.dir/cxa_exception.cpp.o] Error 1
make[2]: *** [src/CMakeFiles/cxxabi_objects.dir/build.make:193: src/CMakeFiles/cxxabi_objects.dir/stdlib_stdexcept.cpp.o] Error 1
make[2]: *** [src/CMakeFiles/cxxabi_objects.dir/build.make:128: src/CMakeFiles/cxxabi_objects.dir/cxa_handlers.cpp.o] Error 1
make[2]: *** [src/CMakeFiles/cxxabi_objects.dir/build.make:89: src/CMakeFiles/cxxabi_objects.dir/cxa_demangle.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:168: src/CMakeFiles/cxxabi_objects.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/jaw2pmdazwk04wp9j9cyd28m2djsy5n6-libc++abi-7.0.0.drv' failed with exit code 2
cannot build derivation '/nix/store/vhljvfp6f8fi5s9019m4g1i1xdw3vf2a-libc++-7.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sim9znlbrqb7vypn4x6qmnv5jd45r49d-cquery-2018-10-14.drv': 1 dependencies couldn't be built
error: build of '/nix/store/sim9znlbrqb7vypn4x6qmnv5jd45r49d-cquery-2018-10-14.drv' failed
```
