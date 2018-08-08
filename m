From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utillinux: fix build w/ncurses, which is ncursesw
Date: Wed, 08 Aug 2018 13:41:37 +0000
Message-ID: <44719.c411409372@nixpkgs.nixlore.dev>
In-Reply-To: <44719@nixpkgs.nixlore.dev>
References: <44719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44719#issuecomment-411409372
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44719&attempt_id=5853ca66-661b-49e5-af4c-f3181074191d)

Attempted: utillinux

Partial log (click to expand)
```
cannot build derivation '/nix/store/kxf717wnb1jbvks9fp5fzlbc47d5yqcs-hexdump-1003.1-2008.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/cwmbjwl6wksdq258a3iq72r7sdgis9dx-script-1003.1-2008.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/4zs7r2gzmwjvvxxqq3544wrh6vyjj037-whereis-1003.1-2008.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/yy7a91ngnvcp335lh4b03rkq8rjdqz8m-write-1003.1-2008.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/2y06lar9k84ca60vmb2yyswps8kgffx7-fdisk-1003.1-2008.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/3r50y8xzl8kl8kgmrk35k96c828x2mqc-fsck-1003.1-2008.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/f7w5h8kvzgwh4yriibnrkikswn2xv53r-mount-1003.1-2008.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/4yvcba1awm4jm613p37hk3rql8hmpgjn-umount-1003.1-2008.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/6fmvf15q1xm4ijv9cfcsni3ffvig45w4-utillinux-1003.1-2008.drv': 13 dependencies couldn't be built
error: build of '/nix/store/6fmvf15q1xm4ijv9cfcsni3ffvig45w4-utillinux-1003.1-2008.drv' failed
```
