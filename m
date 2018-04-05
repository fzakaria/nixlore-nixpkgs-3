From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remake: enable on darwin
Date: Thu, 05 Apr 2018 13:12:10 +0000
Message-ID: <38453.c378930754@nixpkgs.nixlore.dev>
In-Reply-To: <38453@nixpkgs.nixlore.dev>
References: <38453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38453#issuecomment-378930754
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38453&attempt_id=a9d9b6a9-9996-41d1-bfc0-954c3cd05a6a)

Attempted: remake

Partial log (click to expand)
```
 /nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/mkdir -p '/nix/store/dcrjkfc8vhjd94algnw2c4kkrn93mv7m-remake-4.1+dbg-1.1/share/man/man1'
 /nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/install -c -m 644 'make.1' '/nix/store/dcrjkfc8vhjd94algnw2c4kkrn93mv7m-remake-4.1+dbg-1.1/share/man/man1/remake.1'
make[2]: Leaving directory '/private/tmp/nix-build-remake-4.1+dbg-1.1.drv-0/remake-4.1+dbg1.1'
make[1]: Leaving directory '/private/tmp/nix-build-remake-4.1+dbg-1.1.drv-0/remake-4.1+dbg1.1'
post-installation fixup
gzipping man pages under /nix/store/dcrjkfc8vhjd94algnw2c4kkrn93mv7m-remake-4.1+dbg-1.1/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/dcrjkfc8vhjd94algnw2c4kkrn93mv7m-remake-4.1+dbg-1.1/bin
patching script interpreter paths in /nix/store/dcrjkfc8vhjd94algnw2c4kkrn93mv7m-remake-4.1+dbg-1.1
/nix/store/dcrjkfc8vhjd94algnw2c4kkrn93mv7m-remake-4.1+dbg-1.1
```
