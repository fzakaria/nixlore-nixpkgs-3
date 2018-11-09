From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached: 1.5.11 -> 1.5.12
Date: Fri, 09 Nov 2018 18:58:16 +0000
Message-ID: <50050.c437460266@nixpkgs.nixlore.dev>
In-Reply-To: <50050@nixpkgs.nixlore.dev>
References: <50050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50050#issuecomment-437460266
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50050&attempt_id=a38cea44-b391-4b6a-99c4-9057b2d285c0)

Attempted: memcached

Partial log (click to expand)
```
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c -m 644 protocol_binary.h '/nix/store/r7sa1ljkd97nv98wgkhvgr8klj0waaxl-memcached-1.5.12/include/memcached'
make[3]: Leaving directory '/private/tmp/nix-build-memcached-1.5.12.drv-0/memcached-1.5.12'
make[2]: Leaving directory '/private/tmp/nix-build-memcached-1.5.12.drv-0/memcached-1.5.12'
make[1]: Leaving directory '/private/tmp/nix-build-memcached-1.5.12.drv-0/memcached-1.5.12'
post-installation fixup
gzipping man pages under /nix/store/r7sa1ljkd97nv98wgkhvgr8klj0waaxl-memcached-1.5.12/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/r7sa1ljkd97nv98wgkhvgr8klj0waaxl-memcached-1.5.12/bin
patching script interpreter paths in /nix/store/r7sa1ljkd97nv98wgkhvgr8klj0waaxl-memcached-1.5.12
/nix/store/r7sa1ljkd97nv98wgkhvgr8klj0waaxl-memcached-1.5.12
```
