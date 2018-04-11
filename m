From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.bitcoin-abc: 0.16.2 -> 0.17.0
Date: Wed, 11 Apr 2018 10:19:04 +0000
Message-ID: <38743.c380402497@nixpkgs.nixlore.dev>
In-Reply-To: <38743@nixpkgs.nixlore.dev>
References: <38743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38743#issuecomment-380402497
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38743&attempt_id=0605bead-53b5-4c42-b7c0-12b1cae35d39)

Attempted: altcoins.bitcoin-abc

Partial log (click to expand)
```
  CXX      test/test_bitcoin-cuckoocache_tests.o
  CXX      test/test_bitcoin-DoS_tests.o
  CXX      test/test_bitcoin-dstencode_tests.o
  CXX      test/test_bitcoin-excessiveblock_tests.o
  CXX      test/test_bitcoin-getarg_tests.o
  CXX      test/test_bitcoin-hash_tests.o
  CXX      test/test_bitcoin-inv_tests.o
  CXX      test/test_bitcoin-key_tests.o
building of '/nix/store/793kyqajbiilsw4zqkqg1198gij94cy3-bitcoin-abc-0.17.0.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/793kyqajbiilsw4zqkqg1198gij94cy3-bitcoin-abc-0.17.0.drv' failed
```
