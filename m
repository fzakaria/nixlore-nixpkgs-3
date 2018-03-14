From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: 0.92.2 -> 0.92.3
Date: Wed, 14 Mar 2018 20:35:51 +0000
Message-ID: <37018.c373165699@nixpkgs.nixlore.dev>
In-Reply-To: <37018@nixpkgs.nixlore.dev>
References: <37018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37018#issuecomment-373165699
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37018&attempt_id=9afe99bc-5615-43e5-87a1-8773e8e799fa)

Attempted: inkscape

Partial log (click to expand)
```
make[3]: *** [Makefile:751: test-suite.log] Error 1
make[3]: Leaving directory '/build/gsl-2.4/linalg'
make[2]: *** [Makefile:859: check-TESTS] Error 2
make[2]: Leaving directory '/build/gsl-2.4/linalg'
make[1]: *** [Makefile:930: check-am] Error 2
make[1]: Leaving directory '/build/gsl-2.4/linalg'
make: *** [Makefile:961: check-recursive] Error 1
builder for '/nix/store/gpn328f98y13xvh3rkzrqdyfk8m7z8qj-gsl-2.4.drv' failed with exit code 2
cannot build derivation '/nix/store/4mxgvvlj0xbxk25i1g0igpiq0arp79s8-inkscape-0.92.3.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/4mxgvvlj0xbxk25i1g0igpiq0arp79s8-inkscape-0.92.3.drv' failed
```
