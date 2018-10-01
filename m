From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bento4: init at 1.5.1-624
Date: Mon, 01 Oct 2018 22:56:42 +0000
Message-ID: <47632.c426091278@nixpkgs.nixlore.dev>
In-Reply-To: <47632@nixpkgs.nixlore.dev>
References: <47632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47632#issuecomment-426091278
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47632&attempt_id=5e847cc5-9b64-469a-8bac-d4b5cd3542df)

Attempted: bento4

Partial log (click to expand)
```
[ 76%] Building CXX object CMakeFiles/ap4.dir/Source/C++/System/StdC/Ap4StdCFileByteStream.cpp.o
[ 77%] Building CXX object CMakeFiles/ap4.dir/Source/C++/System/Posix/Ap4PosixRandom.cpp.o
/build/source/Source/C++/Crypto/Ap4AesBlockCipher.cpp:93:4: error: #error AP4_PLATFORM_BYTE_ORDER is not set
 #  error AP4_PLATFORM_BYTE_ORDER is not set
    ^~~~~
make[2]: *** [CMakeFiles/ap4.dir/build.make:1610: CMakeFiles/ap4.dir/Source/C++/Crypto/Ap4AesBlockCipher.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:702: CMakeFiles/ap4.dir/all] Error 2
make: *** [Makefile:84: all] Error 2
builder for '/nix/store/60fm2hq8cmkflcjz4w6a6bnpjf8rz8kd-bento4-1.5.1-624.drv' failed with exit code 2
error: build of '/nix/store/60fm2hq8cmkflcjz4w6a6bnpjf8rz8kd-bento4-1.5.1-624.drv' failed
```
