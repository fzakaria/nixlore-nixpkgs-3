From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ne: 3.0.1 -> 3.1.1
Date: Wed, 06 Jun 2018 07:10:12 +0000
Message-ID: <41536.c394964391@nixpkgs.nixlore.dev>
In-Reply-To: <41536@nixpkgs.nixlore.dev>
References: <41536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41536#issuecomment-394964391
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41536&attempt_id=37b59f1f-aef0-4449-b401-372f6f489ce8)

Attempted: ne

Partial log (click to expand)
```
cp -p doc/ne.1 /nix/store/wwwqxgxvabl58a00h10gjl931whn03mx-ne-3.1.1/share/man/man1
cp -pR doc/html doc/ne.txt doc/default.* README.md COPYING NEWS CHANGES /nix/store/wwwqxgxvabl58a00h10gjl931whn03mx-ne-3.1.1/share/doc/ne
if [ -f doc/ne.pdf ]; then cp -p doc/ne.pdf /nix/store/wwwqxgxvabl58a00h10gjl931whn03mx-ne-3.1.1/share/doc/ne ; fi
cp -p doc/ne.info.gz /nix/store/wwwqxgxvabl58a00h10gjl931whn03mx-ne-3.1.1/share/info
install-info --dir-file=/nix/store/wwwqxgxvabl58a00h10gjl931whn03mx-ne-3.1.1/share/info/dir /nix/store/wwwqxgxvabl58a00h10gjl931whn03mx-ne-3.1.1/share/info/ne.info.gz
post-installation fixup
gzipping man pages under /nix/store/wwwqxgxvabl58a00h10gjl931whn03mx-ne-3.1.1/share/man/
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wwwqxgxvabl58a00h10gjl931whn03mx-ne-3.1.1/bin
patching script interpreter paths in /nix/store/wwwqxgxvabl58a00h10gjl931whn03mx-ne-3.1.1
```
