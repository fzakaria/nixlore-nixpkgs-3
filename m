From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libedit: 20170329-3.1 -> 20180525-3.1
Date: Sat, 09 Jun 2018 21:48:54 +0000
Message-ID: <41550.c396001029@nixpkgs.nixlore.dev>
In-Reply-To: <41550@nixpkgs.nixlore.dev>
References: <41550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41550#issuecomment-396001029
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41550&attempt_id=63b6a296-415d-4c88-955e-fe25e1457ab6)

Attempted: libedit

Partial log (click to expand)
```
post-installation fixup
Patching '/nix/store/qr5pjjvzyd9lh8mg12jwky0dcbhmb1ry-libedit-20180525-3.1-dev/lib/pkgconfig/libedit.pc' includedir to output /nix/store/qr5pjjvzyd9lh8mg12jwky0dcbhmb1ry-libedit-20180525-3.1-dev
gzipping man pages under /nix/store/y62crjnmn41zvk0b343lypwig6vpgxkj-libedit-20180525-3.1/share/man/
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/y62crjnmn41zvk0b343lypwig6vpgxkj-libedit-20180525-3.1/lib
patching script interpreter paths in /nix/store/y62crjnmn41zvk0b343lypwig6vpgxkj-libedit-20180525-3.1
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qr5pjjvzyd9lh8mg12jwky0dcbhmb1ry-libedit-20180525-3.1-dev/lib
patching script interpreter paths in /nix/store/qr5pjjvzyd9lh8mg12jwky0dcbhmb1ry-libedit-20180525-3.1-dev
/nix/store/y62crjnmn41zvk0b343lypwig6vpgxkj-libedit-20180525-3.1
```
