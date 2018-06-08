From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached: 1.5.5 -> 1.5.8
Date: Fri, 08 Jun 2018 23:18:37 +0000
Message-ID: <41727.c395917367@nixpkgs.nixlore.dev>
In-Reply-To: <41727@nixpkgs.nixlore.dev>
References: <41727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41727#issuecomment-395917367
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41727&attempt_id=91bea2db-65a5-4631-9634-8e461b3f3d9d)

Attempted: memcached

Partial log (click to expand)
```
 /nix/store/zrq8x931a6pvjj2w816y6bab45wanq39-coreutils-8.29/bin/install -c -m 644 protocol_binary.h '/nix/store/862154gw32i7p10anlcc1a8d5a6633r3-memcached-1.5.8/include/memcached'
make[3]: Leaving directory '/private/tmp/nix-build-memcached-1.5.8.drv-0/memcached-1.5.8'
make[2]: Leaving directory '/private/tmp/nix-build-memcached-1.5.8.drv-0/memcached-1.5.8'
make[1]: Leaving directory '/private/tmp/nix-build-memcached-1.5.8.drv-0/memcached-1.5.8'
post-installation fixup
gzipping man pages under /nix/store/862154gw32i7p10anlcc1a8d5a6633r3-memcached-1.5.8/share/man/
strip is /nix/store/wpnjl52wixb6jln26c9n3mfwq63pv8g4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/862154gw32i7p10anlcc1a8d5a6633r3-memcached-1.5.8/bin
patching script interpreter paths in /nix/store/862154gw32i7p10anlcc1a8d5a6633r3-memcached-1.5.8
/nix/store/862154gw32i7p10anlcc1a8d5a6633r3-memcached-1.5.8
```
