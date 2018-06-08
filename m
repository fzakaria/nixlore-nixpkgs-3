From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talloc: 2.1.12 -> 2.1.13
Date: Fri, 08 Jun 2018 06:23:33 +0000
Message-ID: <41659.c395660398@nixpkgs.nixlore.dev>
In-Reply-To: <41659@nixpkgs.nixlore.dev>
References: <41659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41659#issuecomment-395660398
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41659&attempt_id=94f340f7-501a-4173-8561-80cb2b8d93dd)

Attempted: talloc

Partial log (click to expand)
```
* installing pytalloc.h as /nix/store/5kc9f3ym87liv3dyha01pdz6jpgv5dzd-talloc-2.1.13/include/pytalloc.h
Waf: Leaving directory `/private/tmp/nix-build-talloc-2.1.13.drv-0/talloc-2.1.13/bin'
'install' finished successfully (0.363s)
ar: creating archive /nix/store/5kc9f3ym87liv3dyha01pdz6jpgv5dzd-talloc-2.1.13/lib/libtalloc.a
post-installation fixup
gzipping man pages under /nix/store/5kc9f3ym87liv3dyha01pdz6jpgv5dzd-talloc-2.1.13/share/man/
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5kc9f3ym87liv3dyha01pdz6jpgv5dzd-talloc-2.1.13/lib
patching script interpreter paths in /nix/store/5kc9f3ym87liv3dyha01pdz6jpgv5dzd-talloc-2.1.13
/nix/store/5kc9f3ym87liv3dyha01pdz6jpgv5dzd-talloc-2.1.13
```
