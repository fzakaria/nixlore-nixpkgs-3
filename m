From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catch: add separate derivation for the catch2 branch
Date: Wed, 13 Jun 2018 17:29:08 +0000
Message-ID: <41488.c397020531@nixpkgs.nixlore.dev>
In-Reply-To: <41488@nixpkgs.nixlore.dev>
References: <41488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41488#issuecomment-397020531
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41488&attempt_id=8f85aa60-7d55-4ed5-9a18-cb8e107fdfca)

Attempted: catch, cpp-gsl, libjson-rpc-cpp

Partial log (click to expand)
```
                ~~~~~^~~~~~~~
cc1plus: all warnings being treated as errors
make[2]: *** [CMakeFiles/SelfTest.dir/build.make:1090: CMakeFiles/SelfTest.dir/include/internal/catch_tostring.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:836: CMakeFiles/SelfTest.dir/all] Error 2
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/d44am7420cmcfl7gy5lp0mjvjx366vav-catch-2.2.3.drv' failed with exit code 2
cannot build derivation '/nix/store/84qc0jgmh2k94qm04pznqqm5fq387k87-GSL-unstable-2017-02-15.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hd9kqi36h5ijjay19dvvwq03i9k0wv3v-libjson-rpc-cpp-0.7.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/84qc0jgmh2k94qm04pznqqm5fq387k87-GSL-unstable-2017-02-15.drv', '/nix/store/d44am7420cmcfl7gy5lp0mjvjx366vav-catch-2.2.3.drv', '/nix/store/hd9kqi36h5ijjay19dvvwq03i9k0wv3v-libjson-rpc-cpp-0.7.0.drv' failed
```
