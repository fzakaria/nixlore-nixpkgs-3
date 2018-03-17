From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 4.0.7 -> 4.0.8
Date: Sat, 17 Mar 2018 11:10:46 +0000
Message-ID: <37242.c373912155@nixpkgs.nixlore.dev>
In-Reply-To: <37242@nixpkgs.nixlore.dev>
References: <37242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37242#issuecomment-373912155
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37242&attempt_id=ef2367f8-6f6e-4fb0-a3c8-4e9d9fe03afc)

Attempted: redis

Partial log (click to expand)
```
    INSTALL install
    INSTALL install
    INSTALL install
    INSTALL install
make[1]: Leaving directory '/private/tmp/nix-build-redis-4.0.8.drv-0/redis-4.0.8/src'
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rvajs2vripan6irpi5pyz0s114yp816n-redis-4.0.8/bin
patching script interpreter paths in /nix/store/rvajs2vripan6irpi5pyz0s114yp816n-redis-4.0.8
/nix/store/rvajs2vripan6irpi5pyz0s114yp816n-redis-4.0.8
```
