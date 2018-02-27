From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspatialite: 4.2.0 -> 4.3.0a
Date: Tue, 27 Feb 2018 06:07:55 +0000
Message-ID: <35807.c368758401@nixpkgs.nixlore.dev>
In-Reply-To: <35807@nixpkgs.nixlore.dev>
References: <35807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35807#issuecomment-368758401
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35807&attempt_id=62bea612-858f-44a4-8bc1-73ea1199681a)

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-libspatialite-4.3.0a.drv-0/libspatialite-4.3.0a'
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p '/nix/store/8iwlvyw1y5f8zqjhkh6jnzy5x1zr9dy1-libspatialite-4.3.0a/lib/pkgconfig'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 spatialite.pc '/nix/store/8iwlvyw1y5f8zqjhkh6jnzy5x1zr9dy1-libspatialite-4.3.0a/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-libspatialite-4.3.0a.drv-0/libspatialite-4.3.0a'
make[1]: Leaving directory '/private/tmp/nix-build-libspatialite-4.3.0a.drv-0/libspatialite-4.3.0a'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8iwlvyw1y5f8zqjhkh6jnzy5x1zr9dy1-libspatialite-4.3.0a/lib
patching script interpreter paths in /nix/store/8iwlvyw1y5f8zqjhkh6jnzy5x1zr9dy1-libspatialite-4.3.0a
```
