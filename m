From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.bitcoin-abc: 0.17.0 -> 0.17.1
Date: Thu, 03 May 2018 01:53:50 +0000
Message-ID: <39899.c386172173@nixpkgs.nixlore.dev>
In-Reply-To: <39899@nixpkgs.nixlore.dev>
References: <39899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39899#issuecomment-386172173
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39899&attempt_id=bb58ce7b-8c88-4f31-8809-1e6149715110)

Attempted: altcoins.bitcoin-abc

Partial log (click to expand)
```
  CXX      test/test_bitcoin-allocator_tests.o
  CXX      test/test_bitcoin-base32_tests.o
  CXX      test/test_bitcoin-base58_tests.o
  CXX      test/test_bitcoin-base64_tests.o
  CXX      test/test_bitcoin-bip32_tests.o
  CXX      test/test_bitcoin-blockcheck_tests.o
  CXX      test/test_bitcoin-blockencodings_tests.o
  CXX      test/test_bitcoin-bloom_tests.o
building of '/nix/store/15qixfvpac0wql9dx0pvrk2yndrby29f-bitcoin-abc-0.17.1.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/15qixfvpac0wql9dx0pvrk2yndrby29f-bitcoin-abc-0.17.1.drv' failed
```
