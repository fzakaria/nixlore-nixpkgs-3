From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcraw: 9.27.0 -> 9.28.0
Date: Fri, 08 Jun 2018 17:16:49 +0000
Message-ID: <41716.c395827827@nixpkgs.nixlore.dev>
In-Reply-To: <41716@nixpkgs.nixlore.dev>
References: <41716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41716#issuecomment-395827827
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41716&attempt_id=d3c3b95f-bc0e-441f-be0a-62d1878081e2)

Attempted: dcraw

Partial log (click to expand)
```
install: line 27: iconv: command not found
installing
install flags: install
make: Nothing to be done for 'install'.
post-installation fixup
gzipping man pages under /nix/store/qdbyhmc0bhk7ndswf085kbzbmaz3j0wd-dcraw-9.28.0/share/man/
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qdbyhmc0bhk7ndswf085kbzbmaz3j0wd-dcraw-9.28.0/bin
patching script interpreter paths in /nix/store/qdbyhmc0bhk7ndswf085kbzbmaz3j0wd-dcraw-9.28.0
/nix/store/qdbyhmc0bhk7ndswf085kbzbmaz3j0wd-dcraw-9.28.0
```
