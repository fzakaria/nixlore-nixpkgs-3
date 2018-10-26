From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.bokeh: 0.13.0 -> 1.0.0
Date: Fri, 26 Oct 2018 20:58:40 +0000
Message-ID: <49184.c433541598@nixpkgs.nixlore.dev>
In-Reply-To: <49184@nixpkgs.nixlore.dev>
References: <49184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49184#issuecomment-433541598
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49184&attempt_id=83c4a69c-301c-425f-aea5-207f4573e109)

Attempted: python36Packages.bokeh

Partial log (click to expand)
```
[ 31%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/DominanceFrontier.cpp.o
[ 31%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/EHPersonalities.cpp.o
[ 31%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/GlobalsModRef.cpp.o
[ 31%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/IVUsers.cpp.o
building of '/nix/store/c6y5nyc90yyf6grcyp6basd2xz54afmy-rustc-1.30.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/qsi7vnllifj610ni78z3hs6j7rh3wibf-cargo-1.30.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/smhrlr5a792adilrps8xb5nvfha5029g-geckodriver-unstable-2018-02-24.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vn6vnrgkhkkh58w1d1f76pwwisi22yxy-python3.6-selenium-3.14.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4gzhyz64md569xv5wss5j1xr7jw0sdpb-python3.6-bokeh-1.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/4gzhyz64md569xv5wss5j1xr7jw0sdpb-python3.6-bokeh-1.0.0.drv' failed
```
