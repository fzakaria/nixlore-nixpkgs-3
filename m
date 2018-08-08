From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 4.0.10 -> 4.0.11
Date: Wed, 08 Aug 2018 08:19:43 +0000
Message-ID: <44684.c411326591@nixpkgs.nixlore.dev>
In-Reply-To: <44684@nixpkgs.nixlore.dev>
References: <44684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44684#issuecomment-411326591
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44684&attempt_id=a00bec6d-a9ed-4d4c-9e5b-180923f98b6f)

Attempted: redis

Partial log (click to expand)
```
shrinking /nix/store/jl57p8rcrsznjlcx0hdd9cy6l4d6d926-redis-4.0.11/bin/redis-check-rdb
shrinking /nix/store/jl57p8rcrsznjlcx0hdd9cy6l4d6d926-redis-4.0.11/bin/redis-check-aof
shrinking /nix/store/jl57p8rcrsznjlcx0hdd9cy6l4d6d926-redis-4.0.11/bin/redis-server
shrinking /nix/store/jl57p8rcrsznjlcx0hdd9cy6l4d6d926-redis-4.0.11/bin/redis-cli
shrinking /nix/store/jl57p8rcrsznjlcx0hdd9cy6l4d6d926-redis-4.0.11/bin/redis-benchmark
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jl57p8rcrsznjlcx0hdd9cy6l4d6d926-redis-4.0.11/bin
patching script interpreter paths in /nix/store/jl57p8rcrsznjlcx0hdd9cy6l4d6d926-redis-4.0.11
checking for references to /build in /nix/store/jl57p8rcrsznjlcx0hdd9cy6l4d6d926-redis-4.0.11...
/nix/store/jl57p8rcrsznjlcx0hdd9cy6l4d6d926-redis-4.0.11
```
