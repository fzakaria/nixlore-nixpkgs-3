From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.00.94 -> 1.00.104
Date: Sun, 21 Oct 2018 07:00:51 +0000
Message-ID: <48520.c431644271@nixpkgs.nixlore.dev>
In-Reply-To: <48520@nixpkgs.nixlore.dev>
References: <48520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48520#issuecomment-431644271
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48520&attempt_id=74cf997e-c1a1-415d-80cd-8584805e9af6)

Attempted: freetds

Partial log (click to expand)
```
cannot build derivation '/nix/store/l08jjzb9a20ipvkh5zhg2kvvkacygc64-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/j5qg0xmd39g0sgbf4iba4f3yxw42jnc1-autoconf-2.69.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/bf7512yl89ql16hwssjn12frm7vi6ij9-openssl-1.0.2p.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/jrpzi70wc1x49gm5vjglq56cb9283n80-perl5.28.0-gettext-1.07.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/98gvdznxdyd17cl11ar8hvyzh09w3rld-automake-1.16.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/0xjbmaxyfqz65q0cprcmj9wsar22dj47-help2man-1.47.7.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/34y018y4wj5xch6bfvl2jn72cxwb68w1-libtool-2.4.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/hw3m804zwzgfq3jz8qv26axb3xiv32f7-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/4xn5ifrfa0wbw7mx80910qav1a1lvx4i-freetds-1.00.104.drv': 5 dependencies couldn't be built
error: build of '/nix/store/4xn5ifrfa0wbw7mx80910qav1a1lvx4i-freetds-1.00.104.drv' failed
```
