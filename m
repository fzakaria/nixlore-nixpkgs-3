From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discount: 2.2.3 -> 2.2.3a
Date: Sat, 31 Mar 2018 19:57:08 +0000
Message-ID: <38249.c377719076@nixpkgs.nixlore.dev>
In-Reply-To: <38249@nixpkgs.nixlore.dev>
References: <38249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38249#issuecomment-377719076
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38249&attempt_id=5e1ee350-8bfe-4a97-83a7-e9b3595eb2d9)

Attempted: discount

Partial log (click to expand)
```
/private/tmp/nix-build-discount-2.2.3a.drv-0/discount-2.2.3a/config.md /nix/store/ss05alc2rvfbkyf0jqh0hxd0il4bs0m2-discount-2.2.3a/include
/nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/install -s -m 755 markdown /nix/store/ss05alc2rvfbkyf0jqh0hxd0il4bs0m2-discount-2.2.3a/bin
./librarian.sh install libmarkdown VERSION /nix/store/ss05alc2rvfbkyf0jqh0hxd0il4bs0m2-discount-2.2.3a/lib
/nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/install -m 444 mkdio.h /nix/store/ss05alc2rvfbkyf0jqh0hxd0il4bs0m2-discount-2.2.3a/include
#/nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/install -m 444 libmarkdown.pc
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ss05alc2rvfbkyf0jqh0hxd0il4bs0m2-discount-2.2.3a/lib  /nix/store/ss05alc2rvfbkyf0jqh0hxd0il4bs0m2-discount-2.2.3a/bin
patching script interpreter paths in /nix/store/ss05alc2rvfbkyf0jqh0hxd0il4bs0m2-discount-2.2.3a
/nix/store/ss05alc2rvfbkyf0jqh0hxd0il4bs0m2-discount-2.2.3a
```
