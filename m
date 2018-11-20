From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgconf: init at 1.5.4
Date: Tue, 20 Nov 2018 16:02:15 +0000
Message-ID: <50771.c440326462@nixpkgs.nixlore.dev>
In-Reply-To: <50771@nixpkgs.nixlore.dev>
References: <50771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50771#issuecomment-440326462
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50771&attempt_id=e57251b8-903d-4070-a532-fd300a173da9)

Attempted: pkgconf

Partial log (click to expand)
```
 /nix/store/x005987xqwcb89w7103xnqr7y2m934fx-coreutils-8.30/bin/install -c -m 644  libpkgconf/bsdstubs.h libpkgconf/iter.h libpkgconf/libpkgconf.h libpkgconf/stdinc.h libpkgconf/libpkgconf-api.h '/nix/store/29f49jn9p7rcc1hi15cjd9f7vhjq9m4g-pkgconf-1.5.4/include/pkgconf/libpkgconf'
 /nix/store/x005987xqwcb89w7103xnqr7y2m934fx-coreutils-8.30/bin/mkdir -p '/nix/store/29f49jn9p7rcc1hi15cjd9f7vhjq9m4g-pkgconf-1.5.4/lib/pkgconfig'
 /nix/store/x005987xqwcb89w7103xnqr7y2m934fx-coreutils-8.30/bin/install -c -m 644 libpkgconf.pc '/nix/store/29f49jn9p7rcc1hi15cjd9f7vhjq9m4g-pkgconf-1.5.4/lib/pkgconfig'
make[1]: Leaving directory '/private/tmp/nix-build-pkgconf-1.5.4.drv-0/pkgconf-1.5.4'
post-installation fixup
gzipping man pages under /nix/store/29f49jn9p7rcc1hi15cjd9f7vhjq9m4g-pkgconf-1.5.4/share/man/
strip is /nix/store/rk3p99jbj4idl3dkkg1rxja5gz0qgs98-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/29f49jn9p7rcc1hi15cjd9f7vhjq9m4g-pkgconf-1.5.4/lib  /nix/store/29f49jn9p7rcc1hi15cjd9f7vhjq9m4g-pkgconf-1.5.4/bin
patching script interpreter paths in /nix/store/29f49jn9p7rcc1hi15cjd9f7vhjq9m4g-pkgconf-1.5.4
/nix/store/29f49jn9p7rcc1hi15cjd9f7vhjq9m4g-pkgconf-1.5.4
```
