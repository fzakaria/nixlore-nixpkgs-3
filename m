From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] monero-gui: 2018-03-31 -> 0.12.0.0
Date: Tue, 03 Apr 2018 21:04:56 +0000
Message-ID: <38408.c378398895@nixpkgs.nixlore.dev>
In-Reply-To: <38408@nixpkgs.nixlore.dev>
References: <38408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38408#issuecomment-378398895
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38408&attempt_id=85ab4ed4-1e0e-4e24-99da-a508a3b6d4f8)

Attempted: monero-gui

Partial log (click to expand)
```
[ 86%] Linking CXX executable ../../bin/monero-blockchain-import
clang-5.0: warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]
ld: framework not found PCSC
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [src/blockchain_utilities/CMakeFiles/blockchain_import.dir/build.make:189: bin/monero-blockchain-import] Error 1
make[1]: *** [CMakeFiles/Makefile2:3126: src/blockchain_utilities/CMakeFiles/blockchain_import.dir/all] Error 2
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/kfh8znhdz79xka2h262128i5dmhwxwqq-monero-0.12.0.0.drv' failed with exit code 2
cannot build derivation '/nix/store/4y1j9nfq8ch7yg2cmwacjl5igxp6wnym-monero-gui-0.12.0.0.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/4y1j9nfq8ch7yg2cmwacjl5igxp6wnym-monero-gui-0.12.0.0.drv' failed
```
