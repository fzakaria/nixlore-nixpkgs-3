From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.redis: 2.10.6 -> 3.0.1
Date: Sun, 18 Nov 2018 14:08:55 +0000
Message-ID: <50589.c439695672@nixpkgs.nixlore.dev>
In-Reply-To: <50589@nixpkgs.nixlore.dev>
References: <50589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50589#issuecomment-439695672
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50589&attempt_id=910ac4e0-3f72-4009-a4b5-f561ae8b3da6)

Attempted: python36Packages.redis

Partial log (click to expand)
```
Installing collected packages: redis
Successfully installed redis-3.0.1
/build/redis-3.0.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7wbv8k1g5hbp1gr5jr83mlmxp0kbkvd8-python3.6-redis-3.0.1
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7wbv8k1g5hbp1gr5jr83mlmxp0kbkvd8-python3.6-redis-3.0.1/lib
patching script interpreter paths in /nix/store/7wbv8k1g5hbp1gr5jr83mlmxp0kbkvd8-python3.6-redis-3.0.1
checking for references to /build in /nix/store/7wbv8k1g5hbp1gr5jr83mlmxp0kbkvd8-python3.6-redis-3.0.1...
/nix/store/7wbv8k1g5hbp1gr5jr83mlmxp0kbkvd8-python3.6-redis-3.0.1
```
