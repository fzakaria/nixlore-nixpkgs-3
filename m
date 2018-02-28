From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shapelib: 1.4.0 -> 1.4.1
Date: Wed, 28 Feb 2018 04:10:34 +0000
Message-ID: <36019.c369115548@nixpkgs.nixlore.dev>
In-Reply-To: <36019@nixpkgs.nixlore.dev>
References: <36019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36019#issuecomment-369115548
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36019&attempt_id=6eb26003-812d-40a0-9713-29af979fe2f6)

Partial log (click to expand)
```
libtool: install: /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c .libs/shpproj /nix/store/28f9ibd0cl17x9ys3yph6mxjkn3g346f-shapelib-1.4.1/bin/shpproj
libtool: install: /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c .libs/shpwkb /nix/store/28f9ibd0cl17x9ys3yph6mxjkn3g346f-shapelib-1.4.1/bin/shpwkb
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-shapelib-1.4.1.drv-0/shapelib-1.4.1/contrib'
make[1]: Leaving directory '/private/tmp/nix-build-shapelib-1.4.1.drv-0/shapelib-1.4.1/contrib'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/28f9ibd0cl17x9ys3yph6mxjkn3g346f-shapelib-1.4.1/lib  /nix/store/28f9ibd0cl17x9ys3yph6mxjkn3g346f-shapelib-1.4.1/bin
patching script interpreter paths in /nix/store/28f9ibd0cl17x9ys3yph6mxjkn3g346f-shapelib-1.4.1
/nix/store/28f9ibd0cl17x9ys3yph6mxjkn3g346f-shapelib-1.4.1
```
