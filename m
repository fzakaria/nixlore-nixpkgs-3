From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perceptualdiff: init at 2.1
Date: Thu, 29 Nov 2018 22:09:45 +0000
Message-ID: <51244.c443012307@nixpkgs.nixlore.dev>
In-Reply-To: <51244@nixpkgs.nixlore.dev>
References: <51244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51244#issuecomment-443012307
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51244&attempt_id=668edfd2-b83c-4482-962e-e43460fa1440)

Attempted: perceptualdiff

Partial log (click to expand)
```
[ 85%] Building CXX object CMakeFiles/perceptualdiff.dir/perceptualdiff.o
[ 85%] Building CXX object CMakeFiles/perceptualdiff.dir/compare_args.o
[100%] Linking CXX executable perceptualdiff
/nix/store/3k95i31hc1cfvv45qgvrpmhvkxlvkg4j-freeimage-3.17.0/lib/libfreeimage.so: undefined reference to `png_init_filter_functions_neon'
collect2: error: ld returned 1 exit status
make[2]: *** [CMakeFiles/perceptualdiff.dir/build.make:101: perceptualdiff] Error 1
make[1]: *** [CMakeFiles/Makefile2:142: CMakeFiles/perceptualdiff.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/gimqlwbziy0zgfv4b830vls0fvxfcmmk-perceptualdiff-2.1.drv' failed with exit code 2
error: build of '/nix/store/gimqlwbziy0zgfv4b830vls0fvxfcmmk-perceptualdiff-2.1.drv' failed
```
