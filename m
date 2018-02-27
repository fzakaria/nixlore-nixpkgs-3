From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached: 1.5.4 -> 1.5.5
Date: Tue, 27 Feb 2018 15:18:41 +0000
Message-ID: <35870.c368912807@nixpkgs.nixlore.dev>
In-Reply-To: <35870@nixpkgs.nixlore.dev>
References: <35870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35870#issuecomment-368912807
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35870&attempt_id=a903a290-46ab-4224-a584-9c8a796a4df8)

Partial log (click to expand)
```
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 protocol_binary.h '/nix/store/jy1l5b8dr5kc9v8az44swkhgqx4024fv-memcached-1.5.5/include/memcached'
make[3]: Leaving directory '/private/tmp/nix-build-memcached-1.5.5.drv-0/memcached-1.5.5'
make[2]: Leaving directory '/private/tmp/nix-build-memcached-1.5.5.drv-0/memcached-1.5.5'
make[1]: Leaving directory '/private/tmp/nix-build-memcached-1.5.5.drv-0/memcached-1.5.5'
post-installation fixup
gzipping man pages under /nix/store/jy1l5b8dr5kc9v8az44swkhgqx4024fv-memcached-1.5.5/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jy1l5b8dr5kc9v8az44swkhgqx4024fv-memcached-1.5.5/bin
patching script interpreter paths in /nix/store/jy1l5b8dr5kc9v8az44swkhgqx4024fv-memcached-1.5.5
/nix/store/jy1l5b8dr5kc9v8az44swkhgqx4024fv-memcached-1.5.5
```
