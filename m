From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dashd: 12.1.3 -> 12.2.3
Date: Sat, 03 Mar 2018 17:45:18 +0000
Message-ID: <36253.c370166073@nixpkgs.nixlore.dev>
In-Reply-To: <36253@nixpkgs.nixlore.dev>
References: <36253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36253#issuecomment-370166073
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36253&attempt_id=b61f50c9-fba0-4a79-a1c1-24dd9f148f7b)

Partial log (click to expand)
```
Generated test/data/sighash.json.h
Generated test/data/alertTests.raw.h
  CXX      test/test_test_dash-arith_uint256_tests.o
  CXX      test/test_test_dash-addrman_tests.o
  CXX      test/test_test_dash-alert_tests.o
  CXX      test/test_test_dash-allocator_tests.o
  CXX      test/test_test_dash-base32_tests.o
  CXX      test/test_test_dash-base58_tests.o
building of '/nix/store/kzkr6m07fdwh5qi6m0ls6h7m7jf67v81-dashpay-0.12.2.3.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/kzkr6m07fdwh5qi6m0ls6h7m7jf67v81-dashpay-0.12.2.3.drv' failed
```
