From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.namecoin: nc0.13.0rc1 -> nc0.15.99-name-tab-beta2
Date: Sat, 10 Mar 2018 12:40:48 +0000
Message-ID: <36548.c372026845@nixpkgs.nixlore.dev>
In-Reply-To: <36548@nixpkgs.nixlore.dev>
References: <36548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36548#issuecomment-372026845
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36548&attempt_id=644809bc-6899-4f8f-8aea-ff8dd99c9b43)

Partial log (click to expand)
```
  CXX      test/test_test_namecoin-base58_tests.o
  CXX      test/test_test_namecoin-base64_tests.o
  CXX      test/test_test_namecoin-bech32_tests.o
  CXX      test/test_test_namecoin-bip32_tests.o
  CXX      test/test_test_namecoin-blockchain_tests.o
  CXX      test/test_test_namecoin-blockencodings_tests.o
  CXX      test/test_test_namecoin-bloom_tests.o
  CXX      test/test_test_namecoin-bswap_tests.o
building of '/nix/store/7arkzs31bgjqi821s6842r46rrrx4x9p-namecoin-nc0.15.99-name-tab-beta2.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/7arkzs31bgjqi821s6842r46rrrx4x9p-namecoin-nc0.15.99-name-tab-beta2.drv' failed
```
