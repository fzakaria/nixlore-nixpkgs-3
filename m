From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin-abc: 0.16.0 -> 0.16.2
Date: Thu, 08 Mar 2018 23:25:34 +0000
Message-ID: <36557.c371660067@nixpkgs.nixlore.dev>
In-Reply-To: <36557@nixpkgs.nixlore.dev>
References: <36557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36557#issuecomment-371660067
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36557&attempt_id=6ac66dbb-ff14-4121-975f-02fb0e3c5ab1)

Partial log (click to expand)
```
  CXX      test/test_test_bitcoin-coins_tests.o
  CXX      test/test_test_bitcoin-compress_tests.o
  CXX      test/test_test_bitcoin-config_tests.o
  CXX      test/test_test_bitcoin-crypto_tests.o
  CXX      test/test_test_bitcoin-cuckoocache_tests.o
  CXX      test/test_test_bitcoin-DoS_tests.o
  CXX      test/test_test_bitcoin-dstencode_tests.o
  CXX      test/test_test_bitcoin-excessiveblock_tests.o
building of '/nix/store/jsajlm0w1mmswrc67aawwry4h0cjgmxf-bitcoin-abc-0.16.2.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/jsajlm0w1mmswrc67aawwry4h0cjgmxf-bitcoin-abc-0.16.2.drv' failed
```
