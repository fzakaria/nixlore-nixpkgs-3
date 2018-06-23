From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] llvmPackages_{38,39}: musl compat, minor cleanup
Date: Sat, 23 Jun 2018 21:21:18 +0000
Message-ID: <42452.c399711392@nixpkgs.nixlore.dev>
In-Reply-To: <42452@nixpkgs.nixlore.dev>
References: <42452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42452#issuecomment-399711392
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42452&attempt_id=3095f024-461d-496b-bdf7-1aed9f83396a)

Attempted: clang_38, clang_39, llvm_38, llvm_39, llvm_4

Partial log (click to expand)
```
  CMakeLists.txt:48 (project)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-llvm-3.9.1.drv-0/llvm/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-llvm-3.9.1.drv-0/llvm/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/mflqk43986xdn3c21dcsn9wx26b6c5qz-llvm-3.9.1.drv' failed with exit code 1
cannot build derivation '/nix/store/917kzx7zd4xm3jxih6rgx313zwlv61qj-clang-3.9.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bb5zj3949pxgz9z7m1x3vpsvz3d6slw2-clang-wrapper-3.9.1.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/bb5zj3949pxgz9z7m1x3vpsvz3d6slw2-clang-wrapper-3.9.1.drv', '/nix/store/dqqfyg36dbbskd1y4j1nsmcpw3m8x8ci-llvm-3.8.1.drv', '/nix/store/l5w5i276lacivkdhngh55jyqndg8m0hs-clang-wrapper-3.8.1.drv', '/nix/store/mflqk43986xdn3c21dcsn9wx26b6c5qz-llvm-3.9.1.drv' failed
```
