From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune: 2018-05-21 -> 2018-08-05
Date: Wed, 08 Aug 2018 22:27:18 +0000
Message-ID: <44706.c411573391@nixpkgs.nixlore.dev>
In-Reply-To: <44706@nixpkgs.nixlore.dev>
References: <44706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44706#issuecomment-411573391
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44706&attempt_id=c8aeebe7-03f5-4779-8b47-19b31b5593d1)

Attempted: kakoune

Partial log (click to expand)
```
[ -e /nix/store/i96kjnzgxv3v7w53wa4wwlr9g4r7g23f-kakoune-unstable-2018-08-05/share/kak/autoload ] || ln -s rc /nix/store/i96kjnzgxv3v7w53wa4wwlr9g4r7g23f-kakoune-unstable-2018-08-05/share/kak/autoload
install -m 0644 ../colors/* /nix/store/i96kjnzgxv3v7w53wa4wwlr9g4r7g23f-kakoune-unstable-2018-08-05/share/kak/colors
install -m 0644 ../README.asciidoc /nix/store/i96kjnzgxv3v7w53wa4wwlr9g4r7g23f-kakoune-unstable-2018-08-05/share/doc/kak
install -m 0644 ../doc/kak.1.gz /nix/store/i96kjnzgxv3v7w53wa4wwlr9g4r7g23f-kakoune-unstable-2018-08-05/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/i96kjnzgxv3v7w53wa4wwlr9g4r7g23f-kakoune-unstable-2018-08-05/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/i96kjnzgxv3v7w53wa4wwlr9g4r7g23f-kakoune-unstable-2018-08-05/bin
patching script interpreter paths in /nix/store/i96kjnzgxv3v7w53wa4wwlr9g4r7g23f-kakoune-unstable-2018-08-05
/nix/store/i96kjnzgxv3v7w53wa4wwlr9g4r7g23f-kakoune-unstable-2018-08-05
```
