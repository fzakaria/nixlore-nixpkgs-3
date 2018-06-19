From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 4.0.9 -> 4.0.10
Date: Tue, 19 Jun 2018 06:36:37 +0000
Message-ID: <42210.c398290288@nixpkgs.nixlore.dev>
In-Reply-To: <42210@nixpkgs.nixlore.dev>
References: <42210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42210#issuecomment-398290288
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42210&attempt_id=d63f02ea-f580-45d7-9b6c-8044bcf91b06)

Attempted: redis

Partial log (click to expand)
```
shrinking /nix/store/d8wwwgy4chkwjf7la3z31qakw7q8zgg4-redis-4.0.10/bin/redis-check-aof
shrinking /nix/store/d8wwwgy4chkwjf7la3z31qakw7q8zgg4-redis-4.0.10/bin/redis-check-rdb
shrinking /nix/store/d8wwwgy4chkwjf7la3z31qakw7q8zgg4-redis-4.0.10/bin/redis-cli
shrinking /nix/store/d8wwwgy4chkwjf7la3z31qakw7q8zgg4-redis-4.0.10/bin/redis-benchmark
shrinking /nix/store/d8wwwgy4chkwjf7la3z31qakw7q8zgg4-redis-4.0.10/bin/redis-server
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d8wwwgy4chkwjf7la3z31qakw7q8zgg4-redis-4.0.10/bin
patching script interpreter paths in /nix/store/d8wwwgy4chkwjf7la3z31qakw7q8zgg4-redis-4.0.10
checking for references to /build in /nix/store/d8wwwgy4chkwjf7la3z31qakw7q8zgg4-redis-4.0.10...
/nix/store/d8wwwgy4chkwjf7la3z31qakw7q8zgg4-redis-4.0.10
```
