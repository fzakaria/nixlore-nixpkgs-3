From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.root_numpy: fix build
Date: Fri, 30 Mar 2018 19:21:42 +0000
Message-ID: <38142.c377601745@nixpkgs.nixlore.dev>
In-Reply-To: <38142@nixpkgs.nixlore.dev>
References: <38142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38142#issuecomment-377601745
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38142&attempt_id=8a4789fc-1755-4569-b2d8-0ff92bba09f2)

Attempted: python.pkgs.root_numpy

Partial log (click to expand)
```
make[3]: Leaving directory '/build/gsl-2.4/linalg'
make[2]: *** [Makefile:859: check-TESTS] Error 2
make[2]: Leaving directory '/build/gsl-2.4/linalg'
make[1]: *** [Makefile:930: check-am] Error 2
make[1]: Leaving directory '/build/gsl-2.4/linalg'
make: *** [Makefile:961: check-recursive] Error 1
builder for '/nix/store/qld87hsx4y62izvlal4kr084k0rv6v9h-gsl-2.4.drv' failed with exit code 2
cannot build derivation '/nix/store/q9klm54y7yqbjis3gqcg4p4la7g86w16-root-6.12.06.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p4rnj2xfpl4v6mb3ql75xsmhs1nnfk8n-python2.7-root_numpy-4.7.3.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/p4rnj2xfpl4v6mb3ql75xsmhs1nnfk8n-python2.7-root_numpy-4.7.3.drv' failed
```
