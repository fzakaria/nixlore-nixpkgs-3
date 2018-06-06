From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.litecoin: 0.15.1 -> 0.16.0
Date: Wed, 06 Jun 2018 09:06:59 +0000
Message-ID: <41545.c394999456@nixpkgs.nixlore.dev>
In-Reply-To: <41545@nixpkgs.nixlore.dev>
References: <41545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41545#issuecomment-394999456
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41545&attempt_id=a01b6a74-68be-4433-be1a-c6144917df3d)

Attempted: altcoins.litecoin

Partial log (click to expand)
```
  CXX      test/test_litecoin-cuckoocache_tests.o
  CXX      test/test_litecoin-DoS_tests.o
  CXX      test/test_litecoin-getarg_tests.o
  CXX      test/test_litecoin-hash_tests.o
  CXX      test/test_litecoin-key_tests.o
  CXX      test/test_litecoin-limitedmap_tests.o
  CXX      test/test_litecoin-dbwrapper_tests.o
  CXX      test/test_litecoin-main_tests.o
building of '/nix/store/l5c44ccfmb6gzyk3745chcaiy1mlpg0p-litecoin-0.16.0.drv' timed out after 3600 seconds
error: build of '/nix/store/l5c44ccfmb6gzyk3745chcaiy1mlpg0p-litecoin-0.16.0.drv' failed
```
