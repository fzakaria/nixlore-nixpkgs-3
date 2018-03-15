From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotwell: 0.27.4 -> 0.28.0
Date: Thu, 15 Mar 2018 14:51:22 +0000
Message-ID: <37112.c373402970@nixpkgs.nixlore.dev>
In-Reply-To: <37112@nixpkgs.nixlore.dev>
References: <37112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37112#issuecomment-373402970
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37112&attempt_id=dccd144f-d481-44c8-9ad4-38d8eb0e6da5)

Attempted: shotwell

Partial log (click to expand)
```
make: *** [Makefile:6746: all] Error 2
builder for '/nix/store/sjv378pq7z13gnzdacb28cyg7bg1c3m1-network-manager-1.10.4.drv' failed with exit code 2
cannot build derivation '/nix/store/hxr738cagz1c9vpvzrjl3m4cr43qp5sl-libproxy-0.4.15.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kmy2f4diqsfhhacmd349kck4p440p82g-glib-networking-2.54.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b242mjxvm3dpgqmc5wapinqcwvbahwli-geoclue-2.4.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2hj6ck3mv439xxki0grvnfxciv7489ng-webkitgtk-2.18.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6lr42wpy2aq52fzff6rka7jk6wz5qx4z-gnome-online-accounts-3.26.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/c4zhp3hzs56amvwr9ykj9zkrmily8mv1-libgdata-0.17.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/81g2bi9qzka3g994fiqm6m17h5l8xhqc-shotwell-0.28.0.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/81g2bi9qzka3g994fiqm6m17h5l8xhqc-shotwell-0.28.0.drv' failed
```
