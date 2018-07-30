From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update Bitcoin and its MiniUPnPc dependency
Date: Mon, 30 Jul 2018 04:16:47 +0000
Message-ID: <44214.c408742090@nixpkgs.nixlore.dev>
In-Reply-To: <44214@nixpkgs.nixlore.dev>
References: <44214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44214#issuecomment-408742090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44214&attempt_id=91d58d09-2120-43bd-b40d-6d497440134b)

Attempted: bitcoin, miniupnpc_2

Partial log (click to expand)
```
  CXX      test/test_bitcoin-coins_tests.o
  CXX      test/test_bitcoin-compress_tests.o
  CXX      test/test_bitcoin-crypto_tests.o
  CXX      test/test_bitcoin-cuckoocache_tests.o
  CXX      test/test_bitcoin-DoS_tests.o
  CXX      test/test_bitcoin-getarg_tests.o
  CXX      test/test_bitcoin-hash_tests.o
  CXX      test/test_bitcoin-key_tests.o
building of '/nix/store/91l2bjdirpflxyvszp6p6sbh2lw2m92h-bitcoin-0.16.2.drv' timed out after 3600 seconds
error: build of '/nix/store/91l2bjdirpflxyvszp6p6sbh2lw2m92h-bitcoin-0.16.2.drv' failed
```
