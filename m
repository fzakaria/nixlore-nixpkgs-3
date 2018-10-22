From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 4.0.11 -> 5.0.0
Date: Mon, 22 Oct 2018 07:43:12 +0000
Message-ID: <48783.c431762761@nixpkgs.nixlore.dev>
In-Reply-To: <48783@nixpkgs.nixlore.dev>
References: <48783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48783#issuecomment-431762761
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48783&attempt_id=ec99091d-c620-4183-bcc6-902e44b34029)

Attempted: redis

Partial log (click to expand)
```
shrinking /nix/store/qa504by56nhb7bim2fgz0sibagfijn3i-redis-5.0.0/bin/redis-check-aof
shrinking /nix/store/qa504by56nhb7bim2fgz0sibagfijn3i-redis-5.0.0/bin/redis-check-rdb
shrinking /nix/store/qa504by56nhb7bim2fgz0sibagfijn3i-redis-5.0.0/bin/redis-cli
shrinking /nix/store/qa504by56nhb7bim2fgz0sibagfijn3i-redis-5.0.0/bin/redis-benchmark
shrinking /nix/store/qa504by56nhb7bim2fgz0sibagfijn3i-redis-5.0.0/bin/redis-server
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qa504by56nhb7bim2fgz0sibagfijn3i-redis-5.0.0/bin
patching script interpreter paths in /nix/store/qa504by56nhb7bim2fgz0sibagfijn3i-redis-5.0.0
checking for references to /build in /nix/store/qa504by56nhb7bim2fgz0sibagfijn3i-redis-5.0.0...
/nix/store/qa504by56nhb7bim2fgz0sibagfijn3i-redis-5.0.0
```
