From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rednotebook: 2.3 -> 2.4
Date: Thu, 15 Mar 2018 11:26:52 +0000
Message-ID: <37090.c373344705@nixpkgs.nixlore.dev>
In-Reply-To: <37090@nixpkgs.nixlore.dev>
References: <37090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37090#issuecomment-373344705
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37090&attempt_id=faa22e92-77ae-4b4a-bcf9-af05328b698a)

Attempted: rednotebook

Partial log (click to expand)
```
make[1]: *** [Makefile:16339: all-recursive] Error 1
make[1]: Leaving directory '/build/NetworkManager-1.10.4'
make: *** [Makefile:6746: all] Error 2
builder for '/nix/store/sjv378pq7z13gnzdacb28cyg7bg1c3m1-network-manager-1.10.4.drv' failed with exit code 2
cannot build derivation '/nix/store/hxr738cagz1c9vpvzrjl3m4cr43qp5sl-libproxy-0.4.15.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kmy2f4diqsfhhacmd349kck4p440p82g-glib-networking-2.54.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b242mjxvm3dpgqmc5wapinqcwvbahwli-geoclue-2.4.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2hj6ck3mv439xxki0grvnfxciv7489ng-webkitgtk-2.18.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qqdslp5j8iyfj21jdwhrm9zc7bbr9mkb-rednotebook-2.4.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/qqdslp5j8iyfj21jdwhrm9zc7bbr9mkb-rednotebook-2.4.drv' failed
```
