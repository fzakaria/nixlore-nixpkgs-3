From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep.system_preferences: 1.1.0 -> 1.2.0
Date: Thu, 27 Sep 2018 15:57:27 +0000
Message-ID: <45832.c425147108@nixpkgs.nixlore.dev>
In-Reply-To: <45832@nixpkgs.nixlore.dev>
References: <45832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45832#issuecomment-425147108
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45832&attempt_id=81f18a52-713a-4922-a967-1e827b08385e)

Attempted: gnustep.system_preferences

Partial log (click to expand)
```
[100%] Linking C executable PropertyIntrospectionTest2_optimised
[100%] Built target PropertyIntrospectionTest2_optimised
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/qx4wgdmv9ca5x5qwg7j0i9353zn3vb4k-libobjc2-1.8.1.drv' failed with exit code 2
cannot build derivation '/nix/store/2m7rbgvxa4lfsqnqfc5chxbfipa3lnmx-gnustep-make-2.7.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/n8ww8886c6h4yzrm1zxnjgcnji27ivfn-gnustep-base-1.25.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/k1xms85gb27nhc8jqx9n8r3alrya36g7-gnustep-gui-0.26.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5l6zgbkdd1jhxnfkm6ba1zirni8r518r-gnustep-back-0.26.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/qgchagba0yky72fch6fp9rf28khj8pp5-system_preferences-1.2.0.drv': 4 dependencies couldn't be built
error: build of '/nix/store/qgchagba0yky72fch6fp9rf28khj8pp5-system_preferences-1.2.0.drv' failed
```
