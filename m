From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached: 1.5.8 -> 1.5.9
Date: Wed, 11 Jul 2018 10:16:41 +0000
Message-ID: <43337.c404119014@nixpkgs.nixlore.dev>
In-Reply-To: <43337@nixpkgs.nixlore.dev>
References: <43337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43337#issuecomment-404119014
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43337&attempt_id=28a0cb87-5da9-44eb-85a2-06d06ea26887)

Attempted: memcached

Partial log (click to expand)
```
make[1]: Leaving directory '/build/memcached-1.5.9'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xqfbkmfq82gc2ynz12xx7g1cgkjfyirn-memcached-1.5.9
shrinking /nix/store/xqfbkmfq82gc2ynz12xx7g1cgkjfyirn-memcached-1.5.9/bin/memcached
gzipping man pages under /nix/store/xqfbkmfq82gc2ynz12xx7g1cgkjfyirn-memcached-1.5.9/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xqfbkmfq82gc2ynz12xx7g1cgkjfyirn-memcached-1.5.9/bin
patching script interpreter paths in /nix/store/xqfbkmfq82gc2ynz12xx7g1cgkjfyirn-memcached-1.5.9
checking for references to /build in /nix/store/xqfbkmfq82gc2ynz12xx7g1cgkjfyirn-memcached-1.5.9...
/nix/store/xqfbkmfq82gc2ynz12xx7g1cgkjfyirn-memcached-1.5.9
```
