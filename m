From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-media: 1.20.1 -> 1.21.0
Date: Wed, 08 Aug 2018 21:44:57 +0000
Message-ID: <44745.c411562551@nixpkgs.nixlore.dev>
In-Reply-To: <44745@nixpkgs.nixlore.dev>
References: <44745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44745#issuecomment-411562551
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44745&attempt_id=b6a0cc2d-a326-4935-934a-f15d8f343da9)

Attempted: mate.mate-media

Partial log (click to expand)
```
'+fp' is not a recognized feature for this target (ignoring feature)
'+fp' is not a recognized feature for this target (ignoring feature)
'+fp' is not a recognized feature for this target (ignoring feature)
building of '/nix/store/nzxz2hn6ssvanp1v6ayprfbprlvx1sf3-rustc-1.27.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/746np0zvbhpa2sr6vkkkpnwsgb9dxdga-cargo-1.27.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q28r339dz25l1mmw8rfbkz1ldcczwzmj-librsvg-2.42.4.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/y3j81m2w0m8ziyz6c0an81icgrxfxh31-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/3v6q3qylgh51cd3nd4i6v8drzms0g241-mate-desktop-1.21.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/7brd8d1lw028gam5a51brakzbjbdgza8-mate-media-1.21.0.drv': 4 dependencies couldn't be built
error: build of '/nix/store/7brd8d1lw028gam5a51brakzbjbdgza8-mate-media-1.21.0.drv' failed
```
