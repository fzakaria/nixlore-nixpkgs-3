From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 4.0.7 -> 4.0.8
Date: Sat, 17 Mar 2018 11:10:35 +0000
Message-ID: <37242.c373912142@nixpkgs.nixlore.dev>
In-Reply-To: <37242@nixpkgs.nixlore.dev>
References: <37242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37242#issuecomment-373912142
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37242&attempt_id=3983150e-d8c3-4d16-9da2-02f549d5e7ac)

Attempted: redis

Partial log (click to expand)
```
shrinking /nix/store/jbp7m1gshmk8an8sb14glwijgw1chvvq-redis-4.0.8/bin/redis-server
shrinking /nix/store/jbp7m1gshmk8an8sb14glwijgw1chvvq-redis-4.0.8/bin/redis-check-aof
shrinking /nix/store/jbp7m1gshmk8an8sb14glwijgw1chvvq-redis-4.0.8/bin/redis-check-rdb
shrinking /nix/store/jbp7m1gshmk8an8sb14glwijgw1chvvq-redis-4.0.8/bin/redis-benchmark
shrinking /nix/store/jbp7m1gshmk8an8sb14glwijgw1chvvq-redis-4.0.8/bin/redis-cli
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jbp7m1gshmk8an8sb14glwijgw1chvvq-redis-4.0.8/bin 
patching script interpreter paths in /nix/store/jbp7m1gshmk8an8sb14glwijgw1chvvq-redis-4.0.8
checking for references to /tmp/nix-build-redis-4.0.8.drv-0 in /nix/store/jbp7m1gshmk8an8sb14glwijgw1chvvq-redis-4.0.8...
/nix/store/jbp7m1gshmk8an8sb14glwijgw1chvvq-redis-4.0.8
```
