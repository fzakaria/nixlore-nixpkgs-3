From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [18.03] firefox{,-bin}: 62.0.3 -> 63.0 & nss: 3.38-> 3.39
Date: Thu, 25 Oct 2018 09:47:48 +0000
Message-ID: <49096.c432987282@nixpkgs.nixlore.dev>
In-Reply-To: <49096@nixpkgs.nixlore.dev>
References: <49096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49096#issuecomment-432987282
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49096&attempt_id=f4e3cd9f-8518-4331-a709-4131cbcefd73)

Attempted: rust-cbindgen

Partial log (click to expand)
```
make[3]: Leaving directory '/build/rustc-1.29.1-src/build/x86_64-unknown-linux-gnu/llvm/build'
make[3]: Entering directory '/build/rustc-1.29.1-src/build/x86_64-unknown-linux-gnu/llvm/build'
[ 72%] Building CXX object lib/Target/AArch64/InstPrinter/CMakeFiles/LLVMAArch64AsmPrinter.dir/AArch64InstPrinter.cpp.o
[ 72%] Building CXX object lib/Target/AArch64/CMakeFiles/LLVMAArch64CodeGen.dir/AArch64ISelDAGToDAG.cpp.o
[ 72%] Building CXX object lib/Target/X86/CMakeFiles/LLVMX86CodeGen.dir/X86WinEHState.cpp.o
[ 72%] Building CXX object lib/Target/AArch64/CMakeFiles/LLVMAArch64CodeGen.dir/AArch64ISelLowering.cpp.o
building of '/nix/store/zrz5vjm0hvv9n5zyaqnabm5gshd6ci0v-rustc-1.29.1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/y3nrfs3krpkc5wgjb1by667g9pzyq4za-cargo-1.29.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3j65w424awdmdvn0c22mg0hwrkb5b6yh-rust-cbindgen-0.6.3.drv': 2 dependencies couldn't be built
error: build of '/nix/store/3j65w424awdmdvn0c22mg0hwrkb5b6yh-rust-cbindgen-0.6.3.drv' failed
```
