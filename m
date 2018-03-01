From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rangev3: 2017-01-30 -> 0.3.5, build and run tests
Date: Thu, 01 Mar 2018 22:07:05 +0000
Message-ID: <36192.c369747696@nixpkgs.nixlore.dev>
In-Reply-To: <36192@nixpkgs.nixlore.dev>
References: <36192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36192#issuecomment-369747696
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36192&attempt_id=2a89faa6-84f6-49a1-9e5a-1f87db2f2b26)

Partial log (click to expand)
```
make[1]: *** [CMakeFiles/Makefile2:768: CMakeFiles/tests_rpl.dir/all] Error 2
[ 12%] Linking CXX executable tests_flat_set
[ 12%] Linking CXX executable tests_algorithm
[ 12%] Linking CXX executable tests_flat_map
[ 12%] Built target tests_flat_set
[ 12%] Built target tests_algorithm
[ 12%] Built target tests_flat_map
make: *** [Makefile:84: all] Error 2
builder for '/nix/store/b0xba3i9iksmjdl7mgz88l33w1hfp51s-telegram-desktop-1.2.6.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/b0xba3i9iksmjdl7mgz88l33w1hfp51s-telegram-desktop-1.2.6.drv' failed
```
