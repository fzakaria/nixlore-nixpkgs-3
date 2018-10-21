From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefoxPackages.tor-browser: 7.5.6 -> 8.0.2
Date: Sun, 21 Oct 2018 13:35:21 +0000
Message-ID: <48715.c431669287@nixpkgs.nixlore.dev>
In-Reply-To: <48715@nixpkgs.nixlore.dev>
References: <48715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48715#issuecomment-431669287
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48715&attempt_id=8e38535f-2595-4f5b-a8f5-e27cd1e795e9)

Attempted: firefoxPackages.firefox

Partial log (click to expand)
```
[ 38%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/ScalarEvolutionAliasAnalysis.cpp.o
[ 39%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/ScalarEvolutionExpander.cpp.o
[ 39%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/ScalarEvolutionNormalization.cpp.o
[ 39%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/SyntheticCountsUtils.cpp.o
building of '/nix/store/ndiac27h0k88cb5f6ms1511dqqd9x8rs-rustc-1.29.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/3vw7d8l20cjdvarfs38c4ky8l5zp72hg-cargo-1.29.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/aabzk4n3lplz1y86alp7wbnnhj465dxr-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4s30k2c6506hf279cdcsixhf0f49d1y1-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9q413cf8vxpfgjnpvs9325hy38pf15i9-firefox-unwrapped-62.0.3.drv': 3 dependencies couldn't be built
error: build of '/nix/store/9q413cf8vxpfgjnpvs9325hy38pf15i9-firefox-unwrapped-62.0.3.drv' failed
```
