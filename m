From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.btc1d: fix darwin build
Date: Sun, 09 Sep 2018 11:29:05 +0000
Message-ID: <46398.c419709399@nixpkgs.nixlore.dev>
In-Reply-To: <46398@nixpkgs.nixlore.dev>
References: <46398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46398#issuecomment-419709399
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46398&attempt_id=602d2139-7a3a-4e48-98b9-68c7adb8cdbc)

Attempted: altcoins.btc1d, altcoins.btc1

Partial log (click to expand)
```
  CXX      test/test_bitcoin-dbwrapper_tests.o
  CXX      test/test_bitcoin-miner_tests.o
test/miner_tests.cpp:34:2: warning: #warning hack [-Wcpp]
 #warning hack
  ^~~~~~~
  CXX      test/test_bitcoin-main_tests.o
building of '/nix/store/38acf6rdx0jgq3jvvzhhin82v55a2np2-bit1d-1.15.1.drv' timed out after 3600 seconds
  CXX      test/test_bitcoin-mempool_tests.o
building of '/nix/store/ld67flc9q8kkyaky7kxv43bvxqgalnl8-bit1-1.15.1.drv' timed out after 3600 seconds
error: build of '/nix/store/38acf6rdx0jgq3jvvzhhin82v55a2np2-bit1d-1.15.1.drv', '/nix/store/ld67flc9q8kkyaky7kxv43bvxqgalnl8-bit1-1.15.1.drv' failed
```
