From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin-classic: 1.3.6 -> 1.3.8
Date: Thu, 08 Mar 2018 23:32:59 +0000
Message-ID: <36560.c371661785@nixpkgs.nixlore.dev>
In-Reply-To: <36560@nixpkgs.nixlore.dev>
References: <36560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36560#issuecomment-371661785
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36560&attempt_id=a6a75d7e-62ce-4440-a913-824696951a07)

Partial log (click to expand)
```
  CXX      test/test_test_bitcoin-bip32_tests.o
  CXX      test/test_test_bitcoin-blocksdb_tests.o
  CXX      test/test_test_bitcoin-bloom_tests.o
  CXX      test/test_test_bitcoin-bswap_tests.o
  CXX      test/test_test_bitcoin-coins_tests.o
  CXX      test/test_test_bitcoin-compress_tests.o
  CXX      test/test_test_bitcoin-crypto_tests.o
  CXX      test/test_test_bitcoin-DoS_tests.o
building of '/nix/store/5h1l38ca4ycv3gnxfpamzgkacjbk1bpq-bitcoin-classic-1.3.8.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/5h1l38ca4ycv3gnxfpamzgkacjbk1bpq-bitcoin-classic-1.3.8.drv' failed
```
