From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] invoice2data: init at 0.2.93
Date: Mon, 28 May 2018 19:04:57 +0000
Message-ID: <40925.c392588070@nixpkgs.nixlore.dev>
In-Reply-To: <40925@nixpkgs.nixlore.dev>
References: <40925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40925#issuecomment-392588070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40925&attempt_id=08afa3b4-f6b4-4999-b801-aba0df01cf35)

Attempted: invoice2data

Partial log (click to expand)
```
make[3]: Leaving directory '/build/rustc-1.25.0-src/build/x86_64-unknown-linux-gnu/llvm/build'
make[3]: Entering directory '/build/rustc-1.25.0-src/build/x86_64-unknown-linux-gnu/llvm/build'
[ 78%] Building CXX object lib/Target/NVPTX/MCTargetDesc/CMakeFiles/LLVMNVPTXDesc.dir/NVPTXMCAsmInfo.cpp.o
[ 78%] Building CXX object lib/Target/NVPTX/MCTargetDesc/CMakeFiles/LLVMNVPTXDesc.dir/NVPTXMCTargetDesc.cpp.o
building of '/nix/store/iwv52k8g0r4brn2dpc10zhz7y40q245s-rustc-1.25.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/m1w2n07q9js00hbxw8r9g96v9r6pfrfs-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qml59i5m9rcy4na5fsavvjn6j28dby07-librsvg-2.42.4.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/fqy3q9d109badaax06jzfcp8ds0y6sw2-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1spizp563nv87qmyzkwabsfz4i5psm2y-python3.6-invoice2data-0.2.93.drv': 3 dependencies couldn't be built
error: build of '/nix/store/1spizp563nv87qmyzkwabsfz4i5psm2y-python3.6-invoice2data-0.2.93.drv' failed
```
