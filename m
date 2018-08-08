From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utillinux: fix build w/ncurses, which is ncursesw
Date: Wed, 08 Aug 2018 13:22:58 +0000
Message-ID: <44719.c411403341@nixpkgs.nixlore.dev>
In-Reply-To: <44719@nixpkgs.nixlore.dev>
References: <44719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44719#issuecomment-411403341
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44719&attempt_id=6eac9c18-9553-4f0a-baf8-80a01b9860d7)

Attempted: utillinux

Partial log (click to expand)
```
cannot build derivation '/nix/store/ajk82vpz46fsci5df8a1vrvvqjqn2p07-libmicrohttpd-0.9.59.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/3lzn7qlsbkz05d2lk91m9f07lcsv108i-pciutils-3.6.1.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/pi1mzqlviwm5jb7qlm7h5qz9f00x2gh5-python3-3.6.6-env.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/j3bj5lbqkn5jm4fy9w5ickafcp31qhnn-gnu-efi-3.0.8.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/6q0w5wxcsj1yf2zyx19b4i2rrlmhr4ci-shadow-4.6.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/8745a8cbm9y8yqn672mhbmjzs5imcqa7-util-linux-2.32.1.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/g9l5h266z9add1ml1dvkrv9qms2zx7y1-glib-2.56.0.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/3vcfgl3xnl74s55wg4nqlxrc3hkrhqai-systemd-239.drv': 42 dependencies couldn't be built
cannot build derivation '/nix/store/8y1zzrn048cwfkl95s23926w53ml0z8d-util-linux-2.32.1.drv': 9 dependencies couldn't be built
error: build of '/nix/store/8y1zzrn048cwfkl95s23926w53ml0z8d-util-linux-2.32.1.drv' failed
```
