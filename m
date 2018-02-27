From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspatialite: 4.2.0 -> 4.3.0a
Date: Tue, 27 Feb 2018 06:08:58 +0000
Message-ID: <35807.c368758541@nixpkgs.nixlore.dev>
In-Reply-To: <35807@nixpkgs.nixlore.dev>
References: <35807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35807#issuecomment-368758541
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35807&attempt_id=25265c96-5f1d-4390-8390-beeb0f39ad7d)

Partial log (click to expand)
```
make[2]: Leaving directory '/tmp/nix-build-libspatialite-4.3.0a.drv-0/libspatialite-4.3.0a'
make[1]: Leaving directory '/tmp/nix-build-libspatialite-4.3.0a.drv-0/libspatialite-4.3.0a'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m0xjxq9ca1fwhwzl6klfaz4kj7v21cnr-libspatialite-4.3.0a
shrinking /nix/store/m0xjxq9ca1fwhwzl6klfaz4kj7v21cnr-libspatialite-4.3.0a/lib/libspatialite.so.7.1.0
shrinking /nix/store/m0xjxq9ca1fwhwzl6klfaz4kj7v21cnr-libspatialite-4.3.0a/lib/mod_spatialite.so.7.1.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/m0xjxq9ca1fwhwzl6klfaz4kj7v21cnr-libspatialite-4.3.0a/lib 
patching script interpreter paths in /nix/store/m0xjxq9ca1fwhwzl6klfaz4kj7v21cnr-libspatialite-4.3.0a
checking for references to /tmp/nix-build-libspatialite-4.3.0a.drv-0 in /nix/store/m0xjxq9ca1fwhwzl6klfaz4kj7v21cnr-libspatialite-4.3.0a...
```
