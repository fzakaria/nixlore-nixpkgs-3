From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.hangul: 1.5.0 -> 1.5.1
Date: Wed, 08 Aug 2018 23:45:09 +0000
Message-ID: <44771.c411589520@nixpkgs.nixlore.dev>
In-Reply-To: <44771@nixpkgs.nixlore.dev>
References: <44771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44771#issuecomment-411589520
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44771&attempt_id=b16c6ac3-22b9-46fc-a945-0e6f1106ea36)

Attempted: ibus-engines.hangul

Partial log (click to expand)
```
-- Performing Test CXX_SUPPORTS_WERROR_DATE_TIME - Success
-- Performing Test CXX_SUPPORTS_WERROR_UNGUARDED_AVAILABILITY_NEW
-- Performing Test CXX_SUPPORTS_WERROR_UNGUARDED_AVAILABILITY_NEW - Failed
building of '/nix/store/nzxz2hn6ssvanp1v6ayprfbprlvx1sf3-rustc-1.27.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/746np0zvbhpa2sr6vkkkpnwsgb9dxdga-cargo-1.27.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q28r339dz25l1mmw8rfbkz1ldcczwzmj-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/y3j81m2w0m8ziyz6c0an81icgrxfxh31-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6a6ziwhs1mpmqc3v4wijrxrjzyksnjh6-ibus-1.5.17.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nkzxc9sx2cbhwhvqxcwyqpdrjkphaq2f-ibus-hangul-1.5.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/nkzxc9sx2cbhwhvqxcwyqpdrjkphaq2f-ibus-hangul-1.5.1.drv' failed
```
