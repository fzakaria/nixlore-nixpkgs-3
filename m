From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] llvmPackages_{38,39}: musl compat, minor cleanup
Date: Sat, 23 Jun 2018 19:08:44 +0000
Message-ID: <42452.c399701706@nixpkgs.nixlore.dev>
In-Reply-To: <42452@nixpkgs.nixlore.dev>
References: <42452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42452#issuecomment-399701706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42452&attempt_id=f1fc63a7-0459-4bb7-b23d-96a1e1783725)

Attempted: clang_38, clang_39, llvm_38, llvm_39, llvm_4

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/60h1rjl5hnc4qvglqzi9w60qjpzx9cy2-clang-wrapper-3.8.1
patching script interpreter paths in /nix/store/60h1rjl5hnc4qvglqzi9w60qjpzx9cy2-clang-wrapper-3.8.1
checking for references to /build in /nix/store/60h1rjl5hnc4qvglqzi9w60qjpzx9cy2-clang-wrapper-3.8.1...
/nix/store/60h1rjl5hnc4qvglqzi9w60qjpzx9cy2-clang-wrapper-3.8.1
/nix/store/29dwqfhv32fks3c9vkfsl2vg9z45l02y-clang-wrapper-3.9.1
/nix/store/wg7nlng6mvfy5i106gya0cv7ll2qrlkz-llvm-3.8.1
/nix/store/gk0wykxybbbp16b1aryb1zacs17ccv7c-llvm-3.9.1
/nix/store/1bl08xv1i79mlzwp16n3a5lyhy8pica3-llvm-4.0.1
```
