From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] atlas: remove
Date: Thu, 08 Nov 2018 21:11:00 +0000
Message-ID: <49776.c437157254@nixpkgs.nixlore.dev>
In-Reply-To: <49776@nixpkgs.nixlore.dev>
References: <49776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49776#issuecomment-437157254
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49776&attempt_id=654fb8bf-486a-4bb9-89ee-fea60df1c568)

Attempted: liblapack, shogun

Partial log (click to expand)
```
[  2%] Building CXX object src/shogun/CMakeFiles/libshogun.dir/base/Parallel.cpp.o
[  2%] Building CXX object src/shogun/CMakeFiles/libshogun.dir/base/Parameter.cpp.o
[  2%] Building CXX object src/shogun/CMakeFiles/libshogun.dir/base/SGObject.cpp.o
/build/ccIHndXN.s: Assembler messages:
/build/ccIHndXN.s:3821: Error: unknown mnemonic `pause' -- `pause'
make[2]: *** [src/shogun/CMakeFiles/libshogun.dir/build.make:1030: src/shogun/CMakeFiles/libshogun.dir/base/SGObject.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:204: src/shogun/CMakeFiles/libshogun.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/yfwy7ndnk7viw6fwlahmfycjm81w883d-shogun-6.0.0.drv' failed with exit code 2
error: build of '/nix/store/yfwy7ndnk7viw6fwlahmfycjm81w883d-shogun-6.0.0.drv' failed
```
