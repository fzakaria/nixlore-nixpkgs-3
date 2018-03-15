From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotwell: 0.27.4 -> 0.28.0
Date: Thu, 15 Mar 2018 14:41:49 +0000
Message-ID: <37112.c373399598@nixpkgs.nixlore.dev>
In-Reply-To: <37112@nixpkgs.nixlore.dev>
References: <37112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37112#issuecomment-373399598
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37112&attempt_id=67d1e0a4-c4f9-46a0-8f4e-b9559a8d33b0)

Attempted: shotwell

Partial log (click to expand)
```
make: *** [Makefile:6746: all] Error 2
builder for '/nix/store/w16a2sspzsknag3qpwprh7n8311lf1hg-network-manager-1.10.4.drv' failed with exit code 2
cannot build derivation '/nix/store/rndjdmf1gkyipxlfi7lywvybb2rzgnwl-libproxy-0.4.15.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hr9gqvvbicapypgad1fhk74jgpbma7ax-glib-networking-2.54.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/52qn8b742r9q2397yc66iwp1gswm2hi7-geoclue-2.4.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/anq1msg4fsimmbm3ykmbwx3y17wng0av-webkitgtk-2.18.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kdrlgs933iblndv45wdgg0zw9s5p49v1-gnome-online-accounts-3.26.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/h4k2943z2ibvz6d54anjli4khryq5xh8-libgdata-0.17.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/y6lflil04yl00lccnp8bcj747ypjq288-shotwell-0.28.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/y6lflil04yl00lccnp8bcj747ypjq288-shotwell-0.28.0.drv' failed
```
