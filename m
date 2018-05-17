From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krusader: 2.6.0 -> 2.7.0
Date: Thu, 17 May 2018 14:52:51 +0000
Message-ID: <40667.c389894975@nixpkgs.nixlore.dev>
In-Reply-To: <40667@nixpkgs.nixlore.dev>
References: <40667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40667#issuecomment-389894975
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40667&attempt_id=b46ca9c4-1911-4764-b529-9881239b4252)

Attempted: krusader

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/qskgr8dgxxwf9z6liljp91hfdnphzbhx-kdeclarative-5.46.0/lib
patching script interpreter paths in /nix/store/qskgr8dgxxwf9z6liljp91hfdnphzbhx-kdeclarative-5.46.0
checking for references to /build in /nix/store/qskgr8dgxxwf9z6liljp91hfdnphzbhx-kdeclarative-5.46.0...
postPatchMkspecs
Moving /nix/store/qskgr8dgxxwf9z6liljp91hfdnphzbhx-kdeclarative-5.46.0/mkspecs to /nix/store/qrfklfjd36ps8knrxp18ycj36zlyckm3-kdeclarative-5.46.0-dev/mkspecs
rmdir: failed to remove '/nix/store/qskgr8dgxxwf9z6liljp91hfdnphzbhx-kdeclarative-5.46.0': Directory not empty
cannot build derivation '/nix/store/l5v79fwz2br96q0rq510843369q49kaw-plasma-framework-5.46.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zc0dygnpqww1k8dxaynaxiz7w1cs9qrg-kinit-5.46.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/j3pk9ri9vy2mwjgcaw2lgq1h9hakrzai-krusader-2.7.0.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/j3pk9ri9vy2mwjgcaw2lgq1h9hakrzai-krusader-2.7.0.drv' failed
```
