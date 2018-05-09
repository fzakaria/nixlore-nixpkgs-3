From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init bulletml and rrootage
Date: Wed, 09 May 2018 04:49:44 +0000
Message-ID: <35482.c387619136@nixpkgs.nixlore.dev>
In-Reply-To: <35482@nixpkgs.nixlore.dev>
References: <35482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35482#issuecomment-387619136
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35482&attempt_id=8d19d54d-eb3e-4200-8175-e216db13b42d)

Attempted: bulletml, rrootage

Partial log (click to expand)
```
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:17: libbulletml.so] Error 1
make: Leaving directory '/private/tmp/nix-build-bulletml-0.0.6.drv-0/bulletml/src'
builder for '/nix/store/dcvyh3nd7v6mxqdyp1cgdzky58z1szcr-bulletml-0.0.6.drv' failed with exit code 2
copying path '/nix/store/jqy9pna6kb19wxfw4cjim7ajvqc5487k-apple-framework-Cocoa' from 'https://cache.nixos.org'...
copying path '/nix/store/abldjv9ykqqsgh8pax2imv5g2aa3k8zb-SDL-1.2.15-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/w4xpcvgnnw16y4ij9l2wvwdriynpgdh9-smpeg-svn390' from 'https://cache.nixos.org'...
copying path '/nix/store/6sbwx27x5xb65pcs1675cmdy2dvnm9ka-SDL_mixer-1.2.12' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/yrd2pijx9q9sd5is4jqibrsq1m4h4fk7-rrootage-0.23a.drv': 1 dependencies couldn't be built
error: build of '/nix/store/dcvyh3nd7v6mxqdyp1cgdzky58z1szcr-bulletml-0.0.6.drv', '/nix/store/yrd2pijx9q9sd5is4jqibrsq1m4h4fk7-rrootage-0.23a.drv' failed
```
