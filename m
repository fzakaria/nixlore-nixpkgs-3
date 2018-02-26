From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_4: fix cosmetic issue in help output
Date: Mon, 26 Feb 2018 15:50:19 +0000
Message-ID: <35674.c368547584@nixpkgs.nixlore.dev>
In-Reply-To: <35674@nixpkgs.nixlore.dev>
References: <35674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35674#issuecomment-368547584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35674&attempt_id=c4ba1223-a0ec-417a-a861-f78cdc5168a6)

Partial log (click to expand)
```
[ 48%] Building LanaiGenSubtargetInfo.inc...
[ 48%] Updating LanaiGenSubtargetInfo.inc...
[ 48%] Built target LanaiCommonTableGen
Scanning dependencies of target LLVMLanaiCodeGen
[ 48%] Building CXX object lib/Target/Lanai/CMakeFiles/LLVMLanaiCodeGen.dir/LanaiAsmPrinter.cpp.o
[ 48%] Building CXX object lib/Target/Lanai/CMakeFiles/LLVMLanaiCodeGen.dir/LanaiDelaySlotFiller.cpp.o
[ 48%] Building CXX object lib/Target/Lanai/CMakeFiles/LLVMLanaiCodeGen.dir/LanaiFrameLowering.cpp.o
[ 48%] Building CXX object lib/Target/Lanai/CMakeFiles/LLVMLanaiCodeGen.dir/LanaiInstrInfo.cpp.o
building of ‘/nix/store/jphpnkssr438h7y6kvpbgix4yr2crm68-llvm-4.0.1.drv’ timed out after 3600 seconds
error: build of ‘/nix/store/jphpnkssr438h7y6kvpbgix4yr2crm68-llvm-4.0.1.drv’ failed
```
