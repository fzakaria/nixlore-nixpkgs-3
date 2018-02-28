From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanoflann: 1.1.9 -> 1.2.3
Date: Wed, 28 Feb 2018 07:42:53 +0000
Message-ID: <35914.c369148916@nixpkgs.nixlore.dev>
In-Reply-To: <35914@nixpkgs.nixlore.dev>
References: <35914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35914#issuecomment-369148916
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35914&attempt_id=5d90e2b7-a7f2-427e-a44b-d48e83af2ba7)

Partial log (click to expand)
```
 1 FAILED TEST
make[3]: *** [tests/CMakeFiles/run_tests.dir/build.make:57: tests/CMakeFiles/run_tests] Error 1
make[3]: Leaving directory '/build/source/build'
make[2]: *** [CMakeFiles/Makefile2:402: tests/CMakeFiles/run_tests.dir/all] Error 2
make[2]: Leaving directory '/build/source/build'
make[1]: *** [CMakeFiles/Makefile2:377: tests/CMakeFiles/test.dir/rule] Error 2
make[1]: Leaving directory '/build/source/build'
make: *** [Makefile:255: test] Error 2
builder for '/nix/store/2cnslw521yx6ip9lq1cfkd45d3v3hw08-nanoflann-1.2.3.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/2cnslw521yx6ip9lq1cfkd45d3v3hw08-nanoflann-1.2.3.drv' failed
```
