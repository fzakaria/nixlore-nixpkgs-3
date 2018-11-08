From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 5.0.0 -> 5.0.1
Date: Thu, 08 Nov 2018 21:23:19 +0000
Message-ID: <49945.c437160852@nixpkgs.nixlore.dev>
In-Reply-To: <49945@nixpkgs.nixlore.dev>
References: <49945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49945#issuecomment-437160852
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49945&attempt_id=fbed5f7c-2b5e-4754-a61b-71c26bc60c98)

Attempted: redis

Partial log (click to expand)
```
shrinking /nix/store/4zvfdp9wvb9cfsqc7h2kv9mrpkk7s4v3-redis-5.0.1/bin/redis-check-aof
shrinking /nix/store/4zvfdp9wvb9cfsqc7h2kv9mrpkk7s4v3-redis-5.0.1/bin/redis-check-rdb
shrinking /nix/store/4zvfdp9wvb9cfsqc7h2kv9mrpkk7s4v3-redis-5.0.1/bin/redis-cli
shrinking /nix/store/4zvfdp9wvb9cfsqc7h2kv9mrpkk7s4v3-redis-5.0.1/bin/redis-benchmark
shrinking /nix/store/4zvfdp9wvb9cfsqc7h2kv9mrpkk7s4v3-redis-5.0.1/bin/redis-server
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4zvfdp9wvb9cfsqc7h2kv9mrpkk7s4v3-redis-5.0.1/bin
patching script interpreter paths in /nix/store/4zvfdp9wvb9cfsqc7h2kv9mrpkk7s4v3-redis-5.0.1
checking for references to /build in /nix/store/4zvfdp9wvb9cfsqc7h2kv9mrpkk7s4v3-redis-5.0.1...
/nix/store/4zvfdp9wvb9cfsqc7h2kv9mrpkk7s4v3-redis-5.0.1
```
