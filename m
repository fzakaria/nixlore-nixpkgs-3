From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init bulletml and rrootage
Date: Tue, 22 May 2018 07:08:36 +0000
Message-ID: <35482.c390885736@nixpkgs.nixlore.dev>
In-Reply-To: <35482@nixpkgs.nixlore.dev>
References: <35482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35482#issuecomment-390885736
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35482&attempt_id=13948908-ee05-4a6e-a5bc-b046e2cc19c3)

Attempted: bulletml, rrootage

Partial log (click to expand)
```
        -Wl,-soname,libbulletml.so.0d2 \
        -o libbulletml.so.0d2.0 \
        *.o tinyxml/tiny*.o
ld: unknown option: -soname
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:17: libbulletml.so] Error 1
make: Leaving directory '/private/tmp/nix-build-bulletml-0.0.6.drv-0/bulletml/src'
builder for '/nix/store/dcvyh3nd7v6mxqdyp1cgdzky58z1szcr-bulletml-0.0.6.drv' failed with exit code 2
cannot build derivation '/nix/store/y7y7jbs412qk87jzch7ck6v1rjlzshq0-rrootage-0.23a.drv': 1 dependencies couldn't be built
error: build of '/nix/store/dcvyh3nd7v6mxqdyp1cgdzky58z1szcr-bulletml-0.0.6.drv', '/nix/store/y7y7jbs412qk87jzch7ck6v1rjlzshq0-rrootage-0.23a.drv' failed
```
