From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Linux 4.14.13, 4.4.111, 4.9.76
Date: Wed, 10 Jan 2018 13:54:40 +0000
Message-ID: <33696.r87841031@nixpkgs.nixlore.dev>
In-Reply-To: <33696@nixpkgs.nixlore.dev>
References: <33696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33696#pullrequestreview-87841031
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
  CC [M]  drivers/net/ethernet/samsung/sxgbe/sxgbe_core.o
  CC [M]  drivers/net/ethernet/samsung/sxgbe/sxgbe_mtl.o
  CC [M]  drivers/net/ethernet/samsung/sxgbe/sxgbe_mdio.o
  CC [M]  drivers/net/ethernet/samsung/sxgbe/sxgbe_ethtool.o
  LD [M]  drivers/net/ethernet/samsung/sxgbe/samsung-sxgbe.o
  LD      drivers/net/ethernet/seeq/built-in.o
  LD      drivers/net/ethernet/sfc/built-in.o
  CC [M]  drivers/net/ethernet/sfc/efx.o
building of ‘/nix/store/3w483gb5415zdqfkjpcn5hibxhbp645s-linux-4.9.76.drv’ timed out after 3600 seconds
error: build of ‘/nix/store/3w483gb5415zdqfkjpcn5hibxhbp645s-linux-4.9.76.drv’, ‘/nix/store/wv5kilbkwy98r8z2q6b30q8cmcihvcqm-linux-4.14.13.drv’, ‘/nix/store/y7lgyb8lyvz7gbnk67l099vvf0ch4ig6-linux-4.4.111.drv’ failed
```
