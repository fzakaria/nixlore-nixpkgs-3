From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpg123: 1.25.8 -> 1.25.10
Date: Tue, 03 Apr 2018 19:36:34 +0000
Message-ID: <38403.c378370300@nixpkgs.nixlore.dev>
In-Reply-To: <38403@nixpkgs.nixlore.dev>
References: <38403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38403#issuecomment-378370300
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38403&attempt_id=6b6b084e-bc18-4d0b-a01a-198fc5a3af59)

Attempted: mpg123

Partial log (click to expand)
```
 /nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/install -c -m 644 src/libmpg123/mpg123.h src/libout123/out123.h '/nix/store/aqq7kg8kixasykrpwdv7ykf8d0riqi5r-mpg123-1.25.10/include'
 /nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/mkdir -p '/nix/store/aqq7kg8kixasykrpwdv7ykf8d0riqi5r-mpg123-1.25.10/lib/pkgconfig'
 /nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/install -c -m 644 libmpg123.pc libout123.pc '/nix/store/aqq7kg8kixasykrpwdv7ykf8d0riqi5r-mpg123-1.25.10/lib/pkgconfig'
make[1]: Leaving directory '/private/tmp/nix-build-mpg123-1.25.10.drv-0/mpg123-1.25.10'
post-installation fixup
gzipping man pages under /nix/store/aqq7kg8kixasykrpwdv7ykf8d0riqi5r-mpg123-1.25.10/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/aqq7kg8kixasykrpwdv7ykf8d0riqi5r-mpg123-1.25.10/lib  /nix/store/aqq7kg8kixasykrpwdv7ykf8d0riqi5r-mpg123-1.25.10/bin
patching script interpreter paths in /nix/store/aqq7kg8kixasykrpwdv7ykf8d0riqi5r-mpg123-1.25.10
/nix/store/aqq7kg8kixasykrpwdv7ykf8d0riqi5r-mpg123-1.25.10
```
