From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liferea: 1.12.1 -> 1.12.2
Date: Fri, 16 Mar 2018 02:43:56 +0000
Message-ID: <37059.c373586573@nixpkgs.nixlore.dev>
In-Reply-To: <37059@nixpkgs.nixlore.dev>
References: <37059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37059#issuecomment-373586573
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37059&attempt_id=bcb1eedf-9cc9-412a-8139-bf45fa95a1b4)

Attempted: liferea

Partial log (click to expand)
```
make[1]: *** [Makefile:16922: all-recursive] Error 1
make[1]: Leaving directory '/build/NetworkManager-1.10.4'
make: *** [Makefile:7366: all] Error 2
builder for '/nix/store/rga6i0v0lpjnqf678az8diq41kad091y-network-manager-1.10.4.drv' failed with exit code 2
cannot build derivation '/nix/store/khq9vsy4fzrnzzw1v54vv5sf5rvx370c-libproxy-0.4.15.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kl35ldzk7x2rfx4789x2h7yb51s2y1sr-glib-networking-2.54.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/y0sd4s5czl1bpjjfvd0dw9bx3f04nxb9-geoclue-2.4.7.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/k63nmc3a859w7y01175sqid7cpc8b84i-webkitgtk-2.18.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lbgjfggvs5iiv1wzgvi4wzc9zxnv9x05-liferea-1.12.2.drv': 6 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/lbgjfggvs5iiv1wzgvi4wzc9zxnv9x05-liferea-1.12.2.drv' failed
```
