From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] atlas: remove
Date: Wed, 07 Nov 2018 19:40:38 +0000
Message-ID: <49776.c436751714@nixpkgs.nixlore.dev>
In-Reply-To: <49776@nixpkgs.nixlore.dev>
References: <49776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49776#issuecomment-436751714
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49776&attempt_id=75629c01-88ea-4e56-899b-13faf947b27f)

Attempted: liblapack, shogun

Partial log (click to expand)
```
./Main/ColPackHeaders.h:61:11: fatal error: 'omp.h' file not found
        #include <omp.h>
                 ^~~~~~~
1 error generated.
make[1]: *** [Makefile:1489: SampleDrivers/Basic/color_bipartite_graph_using_BipartiteGraphBicoloringInterface.o] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-ColPack-1.0.10.drv-0/source'
make: *** [Makefile:859: all] Error 2
builder for '/nix/store/2qdwr8gif8qixqvn5xfh0y6hvqg2q4f1-ColPack-1.0.10.drv' failed with exit code 2
cannot build derivation '/nix/store/bmabvfgglparcmcjcr6ygyl2wvs6843b-shogun-6.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bmabvfgglparcmcjcr6ygyl2wvs6843b-shogun-6.0.0.drv' failed
```
