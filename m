From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.btc1: 1.14.5 -> 1.15.1
Date: Sat, 10 Mar 2018 02:00:05 +0000
Message-ID: <36712.c371993431@nixpkgs.nixlore.dev>
In-Reply-To: <36712@nixpkgs.nixlore.dev>
References: <36712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36712#issuecomment-371993431
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36712&attempt_id=c2b24530-14b8-449a-8739-f11cecec3663)

Partial log (click to expand)
```
  CXX      test/test_test_bitcoin-DoS_tests.o
  CXX      test/test_test_bitcoin-getarg_tests.o
  CXX      test/test_test_bitcoin-hash_tests.o
  CXX      test/test_test_bitcoin-key_tests.o
  CXX      test/test_test_bitcoin-limitedmap_tests.o
  CXX      test/test_test_bitcoin-dbwrapper_tests.o
  CXX      test/test_test_bitcoin-main_tests.o
  CXX      test/test_test_bitcoin-mempool_tests.o
building of '/nix/store/01w5ndijaj6vgg7sx7cx7bp1s0k4ky64-bit1-1.15.1.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/01w5ndijaj6vgg7sx7cx7bp1s0k4ky64-bit1-1.15.1.drv' failed
```
