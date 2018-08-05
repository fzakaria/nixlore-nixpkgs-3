From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantata: 2.2.0 -> 2.3.2
Date: Sun, 05 Aug 2018 21:11:36 +0000
Message-ID: <44514.c410548320@nixpkgs.nixlore.dev>
In-Reply-To: <44514@nixpkgs.nixlore.dev>
References: <44514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44514#issuecomment-410548320
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44514&attempt_id=02023717-7854-4002-88b7-22c002209bd8)

Attempted: cantata

Partial log (click to expand)
```
cannot build derivation '/nix/store/18kj7ky8baf7lvbq3gwi0jibajb5r8vn-volume_key-0.3.11.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5n0xdl98wfbz606hsqxh0d03dafa78sy-libblockdev-2.18.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/bc7yljdbii83bxh925vbngcxa8mq897i-qtmultimedia-5.11.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/fii68a96pzcqq52rj5p36mblxdk3bk9c-udisks-2.7.7.drv': 5 dependencies couldn't be built
building of '/nix/store/75j10c72v9islm5yg6b162dyr4p0fk9k-rustc-1.27.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/b1q3x66rcsnqq8xfmi8k85537af8inzc-cargo-1.27.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/h0825d7cbhyl5545zfb32p6xmqqvgcds-librsvg-2.42.4.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/g0n63azynprj77vw0ascl4q0ly0z68hj-vlc-3.0.3.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/cdb4xgy7bjl4v4rp2b7j9if955ryrjjy-cantata-2.3.2.drv': 7 dependencies couldn't be built
error: build of '/nix/store/cdb4xgy7bjl4v4rp2b7j9if955ryrjjy-cantata-2.3.2.drv' failed
```
