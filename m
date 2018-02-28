From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unittest-cpp: 1.6.1 -> 2.0.0
Date: Wed, 28 Feb 2018 04:59:26 +0000
Message-ID: <36077.c369122070@nixpkgs.nixlore.dev>
In-Reply-To: <36077@nixpkgs.nixlore.dev>
References: <36077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36077#issuecomment-369122070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36077&attempt_id=944a2016-c134-4016-b1c3-abd02649a9c4)

Partial log (click to expand)
```
[100%] Linking CXX executable TestUnitTest++
Running unit tests
TestUnitTest++(9765,0x7fffa537e340) malloc: *** error for object 0x7ffeea44bf30: pointer being freed was not allocated
*** set a breakpoint in malloc_error_break to debug
make[2]: *** [CMakeFiles/TestUnitTest++.dir/build.make:644: TestUnitTest++] Abort trap: 6
make[2]: *** Deleting file 'TestUnitTest++'
make[1]: *** [CMakeFiles/Makefile2:68: CMakeFiles/TestUnitTest++.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/cbh741insps94lcvw2n9i1i8br42ab2f-unittest-cpp-2.0.0.drv' failed with exit code 2
error: build of '/nix/store/cbh741insps94lcvw2n9i1i8br42ab2f-unittest-cpp-2.0.0.drv' failed
```
