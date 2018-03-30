From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talloc: 2.1.11 -> 2.1.12
Date: Fri, 30 Mar 2018 18:14:53 +0000
Message-ID: <38141.c377587223@nixpkgs.nixlore.dev>
In-Reply-To: <38141@nixpkgs.nixlore.dev>
References: <38141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38141#issuecomment-377587223
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38141&attempt_id=9244d0c0-c912-442f-8b35-bfe7de74e2bd)

Attempted: talloc

Partial log (click to expand)
```
* installing pytalloc.h as /nix/store/lk2yfgzw27s3hxbh9ni76px3pzg6dmg8-talloc-2.1.12/include/pytalloc.h
Waf: Leaving directory `/private/tmp/nix-build-talloc-2.1.12.drv-0/talloc-2.1.12/bin'
'install' finished successfully (0.354s)
ar: creating archive /nix/store/lk2yfgzw27s3hxbh9ni76px3pzg6dmg8-talloc-2.1.12/lib/libtalloc.a
post-installation fixup
gzipping man pages under /nix/store/lk2yfgzw27s3hxbh9ni76px3pzg6dmg8-talloc-2.1.12/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lk2yfgzw27s3hxbh9ni76px3pzg6dmg8-talloc-2.1.12/lib
patching script interpreter paths in /nix/store/lk2yfgzw27s3hxbh9ni76px3pzg6dmg8-talloc-2.1.12
/nix/store/lk2yfgzw27s3hxbh9ni76px3pzg6dmg8-talloc-2.1.12
```
