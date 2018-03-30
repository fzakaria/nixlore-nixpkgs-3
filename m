From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 4.0.8 -> 4.0.9
Date: Fri, 30 Mar 2018 23:36:58 +0000
Message-ID: <38154.c377646346@nixpkgs.nixlore.dev>
In-Reply-To: <38154@nixpkgs.nixlore.dev>
References: <38154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38154#issuecomment-377646346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38154&attempt_id=1889d709-81e9-4a2a-bb6e-99be6e97139f)

Attempted: redis

Partial log (click to expand)
```
shrinking /nix/store/li8wiv90v6f9gbsfsg6m9kppyvccmsgg-redis-4.0.9/bin/redis-check-aof
shrinking /nix/store/li8wiv90v6f9gbsfsg6m9kppyvccmsgg-redis-4.0.9/bin/redis-server
shrinking /nix/store/li8wiv90v6f9gbsfsg6m9kppyvccmsgg-redis-4.0.9/bin/redis-benchmark
shrinking /nix/store/li8wiv90v6f9gbsfsg6m9kppyvccmsgg-redis-4.0.9/bin/redis-check-rdb
shrinking /nix/store/li8wiv90v6f9gbsfsg6m9kppyvccmsgg-redis-4.0.9/bin/redis-cli
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/li8wiv90v6f9gbsfsg6m9kppyvccmsgg-redis-4.0.9/bin
patching script interpreter paths in /nix/store/li8wiv90v6f9gbsfsg6m9kppyvccmsgg-redis-4.0.9
checking for references to /build in /nix/store/li8wiv90v6f9gbsfsg6m9kppyvccmsgg-redis-4.0.9...
/nix/store/li8wiv90v6f9gbsfsg6m9kppyvccmsgg-redis-4.0.9
```
