From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano-wallet: 12.1 -> 14.2
Date: Sat, 30 Jun 2018 13:33:02 +0000
Message-ID: <42803.c401541598@nixpkgs.nixlore.dev>
In-Reply-To: <42803@nixpkgs.nixlore.dev>
References: <42803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42803#issuecomment-401541598
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42803&attempt_id=5565af2e-8958-462c-a513-11ccd9059988)

Attempted: nano-wallet

Partial log (click to expand)
```
[ 98%] Building CXX object CMakeFiles/nano_wallet.dir/rai/rai_wallet/entry.cpp.o
[ 98%] Building CXX object CMakeFiles/nano_wallet.dir/qrc_resources.cpp.o
[100%] Linking CXX executable nano_wallet
[100%] Built target nano_wallet
glibPreInstallPhase
installing
install flags: gsettingsschemadir=/nix/store/myi2xmvqb2p8gl8f0xfjqm1zckkgiqgm-nano-wallet-14.2/share/gsettings-schemas/nano-wallet-14.2/glib-2.0/schemas/ install
[  1%] Built target lmdb
building of '/nix/store/1lar1kkfd5bkb5j9pr8703ljcpmm8l7f-nano-wallet-14.2.drv' timed out after 3600 seconds
error: build of '/nix/store/1lar1kkfd5bkb5j9pr8703ljcpmm8l7f-nano-wallet-14.2.drv' failed
```
