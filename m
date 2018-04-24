From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxima-ecl: Disable failing tests
Date: Tue, 24 Apr 2018 10:50:24 +0000
Message-ID: <39398.c383888460@nixpkgs.nixlore.dev>
In-Reply-To: <39398@nixpkgs.nixlore.dev>
References: <39398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39398#issuecomment-383888460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39398&attempt_id=dd6dc1d2-c6d5-4568-9bc2-559ccf3c9d09)

Attempted: maxima-ecl

Partial log (click to expand)
```
============================================================================
make[3]: *** [Makefile:558: test-suite.log] Error 1
make[3]: Leaving directory '/build/maxima-5.41.0/tests'
make[2]: *** [Makefile:666: check-TESTS] Error 2
make[2]: Leaving directory '/build/maxima-5.41.0/tests'
make[1]: *** [Makefile:792: check-am] Error 2
make[1]: Leaving directory '/build/maxima-5.41.0/tests'
make: *** [Makefile:457: check-recursive] Error 1
builder for '/nix/store/lnk5lh04v451drnbbnzwxbmcyq9mxjb5-maxima-5.41.0.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/lnk5lh04v451drnbbnzwxbmcyq9mxjb5-maxima-5.41.0.drv' failed
```
