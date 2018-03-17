From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 4.0.7 -> 4.0.8
Date: Sat, 17 Mar 2018 11:11:19 +0000
Message-ID: <37242.c373912180@nixpkgs.nixlore.dev>
In-Reply-To: <37242@nixpkgs.nixlore.dev>
References: <37242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37242#issuecomment-373912180
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37242&attempt_id=e47485ae-9d97-4d8a-a00d-804530e29636)

Attempted: redis

Partial log (click to expand)
```
shrinking /nix/store/5c1x8fr7b9drh62nsz4l3p5c24vqyya8-redis-4.0.8/bin/redis-check-aof
shrinking /nix/store/5c1x8fr7b9drh62nsz4l3p5c24vqyya8-redis-4.0.8/bin/redis-check-rdb
shrinking /nix/store/5c1x8fr7b9drh62nsz4l3p5c24vqyya8-redis-4.0.8/bin/redis-cli
shrinking /nix/store/5c1x8fr7b9drh62nsz4l3p5c24vqyya8-redis-4.0.8/bin/redis-benchmark
shrinking /nix/store/5c1x8fr7b9drh62nsz4l3p5c24vqyya8-redis-4.0.8/bin/redis-server
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5c1x8fr7b9drh62nsz4l3p5c24vqyya8-redis-4.0.8/bin
patching script interpreter paths in /nix/store/5c1x8fr7b9drh62nsz4l3p5c24vqyya8-redis-4.0.8
checking for references to /build in /nix/store/5c1x8fr7b9drh62nsz4l3p5c24vqyya8-redis-4.0.8...
/nix/store/5c1x8fr7b9drh62nsz4l3p5c24vqyya8-redis-4.0.8
```
