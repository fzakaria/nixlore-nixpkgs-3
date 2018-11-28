From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] piexif: 1.0.13 -> 1.1.2 (and bunch of other packages)
Date: Wed, 28 Nov 2018 16:21:41 +0000
Message-ID: <49409.c442508282@nixpkgs.nixlore.dev>
In-Reply-To: <49409@nixpkgs.nixlore.dev>
References: <49409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49409#issuecomment-442508282
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49409&attempt_id=8f7dc5c0-ed58-4db7-b74e-c5b9c54ae2a5)

Attempted: pythonPackages.thumbor, pythonPackages.piexif, python3Packages.piexif

Partial log (click to expand)
```
libtool: compile:  clang++ -DHAVE_CONFIG_H -I. -I.. -pthread -DHAVE_PTHREAD=1 -DHAVE_ZLIB=1 -Wall -Wno-sign-compare -O2 -g -std=c++11 -DNDEBUG -c google/protobuf/compiler/java/java_message_builder.cc -o google/protobuf/compiler/java/java_message_builder.o >/dev/null 2>&1
/nix/store/sv35yjk452mggg76bz94nppibj96a66h-bash-4.4-p23/bin/bash ../libtool  --tag=CXX   --mode=compile clang++ -DHAVE_CONFIG_H -I. -I..    -pthread -DHAVE_PTHREAD=1 -DHAVE_ZLIB=1 -Wall -Wno-sign-compare -O2 -g -std=c++11 -DNDEBUG -c -o google/protobuf/compiler/java/java_message_builder_lite.lo google/protobuf/compiler/java/java_message_builder_lite.cc
libtool: compile:  clang++ -DHAVE_CONFIG_H -I. -I.. -pthread -DHAVE_PTHREAD=1 -DHAVE_ZLIB=1 -Wall -Wno-sign-compare -O2 -g -std=c++11 -DNDEBUG -c google/protobuf/compiler/java/java_message_builder_lite.cc  -fno-common -DPIC -o google/protobuf/compiler/java/.libs/java_message_builder_lite.o
libtool: compile:  clang++ -DHAVE_CONFIG_H -I. -I.. -pthread -DHAVE_PTHREAD=1 -DHAVE_ZLIB=1 -Wall -Wno-sign-compare -O2 -g -std=c++11 -DNDEBUG -c google/protobuf/compiler/java/java_message_builder_lite.cc -o google/protobuf/compiler/java/java_message_builder_lite.o >/dev/null 2>&1
building of '/nix/store/w783xj47dpgvc1gaqj22izfh5cmka8gs-protobuf-3.6.1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/4jb0vlx0pkqzpbivc90avbssipprza3p-opencv-3.4.3.drv': 3 dependencies couldn't be built
building of '/nix/store/jl77c90fs3jraylwdcafn3g5703rlgvp-python2.7-pyres-1.5.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/ilvjzrj8xswgkc4ipr5zqam32xhs904k-python2.7-remotecv-2.2.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/cndjzfd5rrrp3z0nnrhbzl3ib8hsfx5k-python2.7-thumbor-6.5.2.drv': 4 dependencies couldn't be built
error: build of '/nix/store/cndjzfd5rrrp3z0nnrhbzl3ib8hsfx5k-python2.7-thumbor-6.5.2.drv' failed
```
