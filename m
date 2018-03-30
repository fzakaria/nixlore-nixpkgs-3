From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 4.0.8 -> 4.0.9
Date: Fri, 30 Mar 2018 23:35:38 +0000
Message-ID: <38154.c377646175@nixpkgs.nixlore.dev>
In-Reply-To: <38154@nixpkgs.nixlore.dev>
References: <38154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38154#issuecomment-377646175
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38154&attempt_id=f15e8f44-b08f-4e5a-815f-be55bb0d4f0b)

Attempted: redis

Partial log (click to expand)
```
shrinking /nix/store/ir6p7agyxyqmdx8km25v57c1ljy7z85d-redis-4.0.9/bin/redis-check-aof
shrinking /nix/store/ir6p7agyxyqmdx8km25v57c1ljy7z85d-redis-4.0.9/bin/redis-check-rdb
shrinking /nix/store/ir6p7agyxyqmdx8km25v57c1ljy7z85d-redis-4.0.9/bin/redis-cli
shrinking /nix/store/ir6p7agyxyqmdx8km25v57c1ljy7z85d-redis-4.0.9/bin/redis-benchmark
shrinking /nix/store/ir6p7agyxyqmdx8km25v57c1ljy7z85d-redis-4.0.9/bin/redis-server
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ir6p7agyxyqmdx8km25v57c1ljy7z85d-redis-4.0.9/bin
patching script interpreter paths in /nix/store/ir6p7agyxyqmdx8km25v57c1ljy7z85d-redis-4.0.9
checking for references to /build in /nix/store/ir6p7agyxyqmdx8km25v57c1ljy7z85d-redis-4.0.9...
/nix/store/ir6p7agyxyqmdx8km25v57c1ljy7z85d-redis-4.0.9
```
