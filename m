From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb: supports darwin
Date: Fri, 22 Jun 2018 06:41:03 +0000
Message-ID: <42360.c399337767@nixpkgs.nixlore.dev>
In-Reply-To: <42360@nixpkgs.nixlore.dev>
References: <42360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42360#issuecomment-399337767
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42360&attempt_id=1fd3c9b9-04d6-4c93-a3d8-d237f5746a56)

Attempted: influxdb

Partial log (click to expand)
```
t7700-repack.sh .................................... ok
t7701-repack-unpack-unreachable.sh ................. ok
t7702-repack-cyclic-alternate.sh ................... ok
t7800-difftool.sh .................................. ok
t7810-grep.sh ...................................... ok
building of '/nix/store/din32f1mc61w3hibsfpq2mwskl3dizf0-git-2.17.1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/5igbxgs54903wsfi89xhf7ynl73vz2dy-go-1.10.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/41crmfk00ja6c8jbpcizzpwpi9xyn9xj-govers-20150109-3b5f175.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9m17zws92ymilffv67xbgmqg8v8j6p8p-influxdb-1.4.1.drv': 2 dependencies couldn't be built
error: build of '/nix/store/9m17zws92ymilffv67xbgmqg8v8j6p8p-influxdb-1.4.1.drv' failed
```
