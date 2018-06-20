From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.bitcoin: 0.16.0 -> 0.16.1
Date: Wed, 20 Jun 2018 01:43:07 +0000
Message-ID: <42288.c398597400@nixpkgs.nixlore.dev>
In-Reply-To: <42288@nixpkgs.nixlore.dev>
References: <42288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42288#issuecomment-398597400
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42288&attempt_id=b0101a16-be9a-4ca8-b740-50b5b413cc57)

Attempted: altcoins.bitcoin

Partial log (click to expand)
```
Generated test/data/tx_invalid.json.h
Generated test/data/tx_valid.json.h
Generated test/data/sighash.json.h
  CXX      test/test_bitcoin-arith_uint256_tests.o
  CXX      test/test_bitcoin-addrman_tests.o
  CXX      test/test_bitcoin-amount_tests.o
  CXX      test/test_bitcoin-allocator_tests.o
  CXX      test/test_bitcoin-base32_tests.o
building of '/nix/store/5m699fvb39b18m6j8z6nv5pz455fijcs-bitcoin-0.16.1.drv' timed out after 3600 seconds
error: build of '/nix/store/5m699fvb39b18m6j8z6nv5pz455fijcs-bitcoin-0.16.1.drv' failed
```
