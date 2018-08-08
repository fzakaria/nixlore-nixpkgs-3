From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 4.0.10 -> 4.0.11
Date: Wed, 08 Aug 2018 08:20:15 +0000
Message-ID: <44684.c411326722@nixpkgs.nixlore.dev>
In-Reply-To: <44684@nixpkgs.nixlore.dev>
References: <44684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44684#issuecomment-411326722
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44684&attempt_id=4cc7c69d-456a-4b4d-95fb-f94b2d63e6a9)

Attempted: redis

Partial log (click to expand)
```
shrinking /nix/store/3vxf2wz0ajg3zzxrliy0plrryjd3biz0-redis-4.0.11/bin/redis-check-aof
shrinking /nix/store/3vxf2wz0ajg3zzxrliy0plrryjd3biz0-redis-4.0.11/bin/redis-check-rdb
shrinking /nix/store/3vxf2wz0ajg3zzxrliy0plrryjd3biz0-redis-4.0.11/bin/redis-cli
shrinking /nix/store/3vxf2wz0ajg3zzxrliy0plrryjd3biz0-redis-4.0.11/bin/redis-benchmark
shrinking /nix/store/3vxf2wz0ajg3zzxrliy0plrryjd3biz0-redis-4.0.11/bin/redis-server
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3vxf2wz0ajg3zzxrliy0plrryjd3biz0-redis-4.0.11/bin
patching script interpreter paths in /nix/store/3vxf2wz0ajg3zzxrliy0plrryjd3biz0-redis-4.0.11
checking for references to /build in /nix/store/3vxf2wz0ajg3zzxrliy0plrryjd3biz0-redis-4.0.11...
/nix/store/3vxf2wz0ajg3zzxrliy0plrryjd3biz0-redis-4.0.11
```
