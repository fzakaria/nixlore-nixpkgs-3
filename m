From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached: 1.5.8 -> 1.5.9
Date: Wed, 11 Jul 2018 10:17:22 +0000
Message-ID: <43337.c404119214@nixpkgs.nixlore.dev>
In-Reply-To: <43337@nixpkgs.nixlore.dev>
References: <43337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43337#issuecomment-404119214
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43337&attempt_id=257af3f1-14e7-43d4-a0ae-98e29128d2e1)

Attempted: memcached

Partial log (click to expand)
```
make[1]: Leaving directory '/build/memcached-1.5.9'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6z2z4n0gw113pgi1nbh9z5ws3yhjcl16-memcached-1.5.9
shrinking /nix/store/6z2z4n0gw113pgi1nbh9z5ws3yhjcl16-memcached-1.5.9/bin/memcached
gzipping man pages under /nix/store/6z2z4n0gw113pgi1nbh9z5ws3yhjcl16-memcached-1.5.9/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6z2z4n0gw113pgi1nbh9z5ws3yhjcl16-memcached-1.5.9/bin
patching script interpreter paths in /nix/store/6z2z4n0gw113pgi1nbh9z5ws3yhjcl16-memcached-1.5.9
checking for references to /build in /nix/store/6z2z4n0gw113pgi1nbh9z5ws3yhjcl16-memcached-1.5.9...
/nix/store/6z2z4n0gw113pgi1nbh9z5ws3yhjcl16-memcached-1.5.9
```
