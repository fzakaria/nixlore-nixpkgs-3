From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 4.0.11 -> 5.0.0
Date: Mon, 22 Oct 2018 07:45:39 +0000
Message-ID: <48783.c431763222@nixpkgs.nixlore.dev>
In-Reply-To: <48783@nixpkgs.nixlore.dev>
References: <48783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48783#issuecomment-431763222
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48783&attempt_id=43aa9c85-80af-42b8-b1e1-e622325e5fb6)

Attempted: redis

Partial log (click to expand)
```
shrinking /nix/store/38k39vi6n0lcdvzprkfbay0bfrrsva6k-redis-5.0.0/bin/redis-server
shrinking /nix/store/38k39vi6n0lcdvzprkfbay0bfrrsva6k-redis-5.0.0/bin/redis-check-aof
shrinking /nix/store/38k39vi6n0lcdvzprkfbay0bfrrsva6k-redis-5.0.0/bin/redis-check-rdb
shrinking /nix/store/38k39vi6n0lcdvzprkfbay0bfrrsva6k-redis-5.0.0/bin/redis-benchmark
shrinking /nix/store/38k39vi6n0lcdvzprkfbay0bfrrsva6k-redis-5.0.0/bin/redis-cli
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/38k39vi6n0lcdvzprkfbay0bfrrsva6k-redis-5.0.0/bin
patching script interpreter paths in /nix/store/38k39vi6n0lcdvzprkfbay0bfrrsva6k-redis-5.0.0
checking for references to /build in /nix/store/38k39vi6n0lcdvzprkfbay0bfrrsva6k-redis-5.0.0...
/nix/store/38k39vi6n0lcdvzprkfbay0bfrrsva6k-redis-5.0.0
```
