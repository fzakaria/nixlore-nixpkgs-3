From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 5.0.0 -> 5.0.1
Date: Thu, 08 Nov 2018 21:22:53 +0000
Message-ID: <49945.c437160732@nixpkgs.nixlore.dev>
In-Reply-To: <49945@nixpkgs.nixlore.dev>
References: <49945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49945#issuecomment-437160732
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49945&attempt_id=09791efe-228f-4f31-987c-d10e3ab523ef)

Attempted: redis

Partial log (click to expand)
```
shrinking /nix/store/3kz9qlxy0cni3lsazfk0qgmrww362i22-redis-5.0.1/bin/redis-server
shrinking /nix/store/3kz9qlxy0cni3lsazfk0qgmrww362i22-redis-5.0.1/bin/redis-check-aof
shrinking /nix/store/3kz9qlxy0cni3lsazfk0qgmrww362i22-redis-5.0.1/bin/redis-check-rdb
shrinking /nix/store/3kz9qlxy0cni3lsazfk0qgmrww362i22-redis-5.0.1/bin/redis-benchmark
shrinking /nix/store/3kz9qlxy0cni3lsazfk0qgmrww362i22-redis-5.0.1/bin/redis-cli
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3kz9qlxy0cni3lsazfk0qgmrww362i22-redis-5.0.1/bin
patching script interpreter paths in /nix/store/3kz9qlxy0cni3lsazfk0qgmrww362i22-redis-5.0.1
checking for references to /build in /nix/store/3kz9qlxy0cni3lsazfk0qgmrww362i22-redis-5.0.1...
/nix/store/3kz9qlxy0cni3lsazfk0qgmrww362i22-redis-5.0.1
```
