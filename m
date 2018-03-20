From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: 3.3.3 -> 4.0.0
Date: Tue, 20 Mar 2018 16:55:48 +0000
Message-ID: <37461.c374674383@nixpkgs.nixlore.dev>
In-Reply-To: <37461@nixpkgs.nixlore.dev>
References: <37461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37461#issuecomment-374674383
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37461&attempt_id=1d4cc15b-e802-458c-b61b-12798298fa73)

Attempted: krita

Partial log (click to expand)
```
make[3]: *** [Makefile:751: test-suite.log] Error 1
make[3]: Leaving directory '/build/gsl-2.4/linalg'
make[2]: *** [Makefile:859: check-TESTS] Error 2
make[2]: Leaving directory '/build/gsl-2.4/linalg'
make[1]: *** [Makefile:930: check-am] Error 2
make[1]: Leaving directory '/build/gsl-2.4/linalg'
make: *** [Makefile:961: check-recursive] Error 1
builder for '/nix/store/p65sz85d0d9aikhiy7fkbk7jrqj0592i-gsl-2.4.drv' failed with exit code 2
cannot build derivation '/nix/store/qxfdx8b94qvn0qy3nim55fhw3cxaikvg-krita-4.0.0.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/qxfdx8b94qvn0qy3nim55fhw3cxaikvg-krita-4.0.0.drv' failed
```
