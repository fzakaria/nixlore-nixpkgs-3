From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.litecoin: 0.14.2 -> 0.15.1
Date: Sat, 10 Mar 2018 10:48:32 +0000
Message-ID: <36738.c372020751@nixpkgs.nixlore.dev>
In-Reply-To: <36738@nixpkgs.nixlore.dev>
References: <36738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36738#issuecomment-372020751
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36738&attempt_id=5c1908d9-0a55-4e06-9408-4f1fe312e970)

Partial log (click to expand)
```
  CXX      test/test_test_litecoin-compress_tests.o
  CXX      test/test_test_litecoin-crypto_tests.o
  CXX      test/test_test_litecoin-cuckoocache_tests.o
  CXX      test/test_test_litecoin-DoS_tests.o
  CXX      test/test_test_litecoin-getarg_tests.o
  CXX      test/test_test_litecoin-hash_tests.o
  CXX      test/test_test_litecoin-key_tests.o
  CXX      test/test_test_litecoin-limitedmap_tests.o
building of '/nix/store/9rv2wyb6r4h3j61gwwy0ajshsw81xh9f-litecoin-0.15.1.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/9rv2wyb6r4h3j61gwwy0ajshsw81xh9f-litecoin-0.15.1.drv' failed
```
