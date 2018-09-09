From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.btc1d: fix darwin build
Date: Sun, 09 Sep 2018 11:21:25 +0000
Message-ID: <46398.c419709039@nixpkgs.nixlore.dev>
In-Reply-To: <46398@nixpkgs.nixlore.dev>
References: <46398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46398#issuecomment-419709039
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46398&attempt_id=952b488e-2a0d-4bb1-afa1-61594edc73b0)

Attempted: altcoins.btc1d, altcoins.btc1

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/03dfab37hr2z2q2aqw79lfifxc3jz6wb-bit1-1.15.1
shrinking /nix/store/03dfab37hr2z2q2aqw79lfifxc3jz6wb-bit1-1.15.1/lib/libbitcoinconsensus.so.0.0.0
shrinking /nix/store/03dfab37hr2z2q2aqw79lfifxc3jz6wb-bit1-1.15.1/bin/test_bitcoin-qt
shrinking /nix/store/03dfab37hr2z2q2aqw79lfifxc3jz6wb-bit1-1.15.1/bin/test_bitcoin
shrinking /nix/store/03dfab37hr2z2q2aqw79lfifxc3jz6wb-bit1-1.15.1/bin/bitcoin-cli
shrinking /nix/store/03dfab37hr2z2q2aqw79lfifxc3jz6wb-bit1-1.15.1/bin/bitcoind
building of '/nix/store/wxziibhisskfxmavyv0wgfpwj0inm2jk-bit1-1.15.1.drv' timed out after 1800 seconds
error: build of '/nix/store/wxziibhisskfxmavyv0wgfpwj0inm2jk-bit1-1.15.1.drv' failed
```
