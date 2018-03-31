From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdvdcss: 1.4.1 -> 1.4.2
Date: Sat, 31 Mar 2018 11:26:45 +0000
Message-ID: <38206.c377686254@nixpkgs.nixlore.dev>
In-Reply-To: <38206@nixpkgs.nixlore.dev>
References: <38206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38206#issuecomment-377686254
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38206&attempt_id=c0616303-e59a-43ce-8238-db26793a018f)

Attempted: libdvdcss

Partial log (click to expand)
```
 /nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/mkdir -p '/nix/store/j428zd1adyqfjad9sjcd577w9v2c2plf-libdvdcss-1.4.2/lib/pkgconfig'
 /nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/install -c -m 644 src/libdvdcss.pc '/nix/store/j428zd1adyqfjad9sjcd577w9v2c2plf-libdvdcss-1.4.2/lib/pkgconfig'
 /nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/mkdir -p '/nix/store/j428zd1adyqfjad9sjcd577w9v2c2plf-libdvdcss-1.4.2/include/dvdcss'
 /nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/install -c -m 644 src/dvdcss/dvdcss.h src/dvdcss/version.h '/nix/store/j428zd1adyqfjad9sjcd577w9v2c2plf-libdvdcss-1.4.2/include/dvdcss'
make[1]: Leaving directory '/private/tmp/nix-build-libdvdcss-1.4.2.drv-0/libdvdcss-1.4.2'
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/j428zd1adyqfjad9sjcd577w9v2c2plf-libdvdcss-1.4.2/lib
patching script interpreter paths in /nix/store/j428zd1adyqfjad9sjcd577w9v2c2plf-libdvdcss-1.4.2
/nix/store/j428zd1adyqfjad9sjcd577w9v2c2plf-libdvdcss-1.4.2
```
