From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perceptualdiff: init at 2.1
Date: Fri, 30 Nov 2018 07:25:20 +0000
Message-ID: <51244.c443115522@nixpkgs.nixlore.dev>
In-Reply-To: <51244@nixpkgs.nixlore.dev>
References: <51244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51244#issuecomment-443115522
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51244&attempt_id=b43f609e-3e72-422e-af0f-795e95bf388d)

Attempted: perceptualdiff

Partial log (click to expand)
```
[ 85%] Building CXX object CMakeFiles/perceptualdiff.dir/compare_args.o
[ 85%] Building CXX object CMakeFiles/perceptualdiff.dir/perceptualdiff.o
[100%] Linking CXX executable perceptualdiff
/nix/store/3k95i31hc1cfvv45qgvrpmhvkxlvkg4j-freeimage-3.17.0/lib/libfreeimage.so: undefined reference to `png_init_filter_functions_neon'
collect2: error: ld returned 1 exit status
make[2]: *** [CMakeFiles/perceptualdiff.dir/build.make:101: perceptualdiff] Error 1
make[1]: *** [CMakeFiles/Makefile2:142: CMakeFiles/perceptualdiff.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/gimqlwbziy0zgfv4b830vls0fvxfcmmk-perceptualdiff-2.1.drv' failed with exit code 2
error: build of '/nix/store/gimqlwbziy0zgfv4b830vls0fvxfcmmk-perceptualdiff-2.1.drv' failed
```
