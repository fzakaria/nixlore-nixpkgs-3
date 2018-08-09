From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utillinux: fix build w/ncurses, which is ncursesw
Date: Thu, 09 Aug 2018 20:20:28 +0000
Message-ID: <44719.c411884289@nixpkgs.nixlore.dev>
In-Reply-To: <44719@nixpkgs.nixlore.dev>
References: <44719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44719#issuecomment-411884289
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44719&attempt_id=51077706-5329-4108-a73e-702e790b4fc5)

Attempted: utillinux

Partial log (click to expand)
```

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
building '/nix/store/i761pafxq8w1raj60bjdk0gym1swphjm-python3-3.6.6-env.drv'...
created 240 symlinks in user environment
cannot build derivation '/nix/store/chca7sss8nvwyjc6n076mh7gnhd1i9hm-systemd-239.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/46zwwqh5vhygkfygdnlyzmvj0lw9vx90-util-linux-2.32.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/46zwwqh5vhygkfygdnlyzmvj0lw9vx90-util-linux-2.32.1.drv' failed
```
