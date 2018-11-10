From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] falkon: enable qtwayland
Date: Sat, 10 Nov 2018 06:42:24 +0000
Message-ID: <49806.c437562841@nixpkgs.nixlore.dev>
In-Reply-To: <49806@nixpkgs.nixlore.dev>
References: <49806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49806#issuecomment-437562841
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49806&attempt_id=cc29a5fa-ebe6-4180-a6e0-5e83cee7e37d)

Attempted: falkon

Partial log (click to expand)
```
shrinking /nix/store/f39gwg6ysh3kdc7iv4mgvp1mb36lzqkk-falkon-3.0.1/lib/qt-5.11/plugins/falkon/FlashCookieManager.so
shrinking /nix/store/f39gwg6ysh3kdc7iv4mgvp1mb36lzqkk-falkon-3.0.1/lib/qt-5.11/plugins/falkon/AutoScroll.so
shrinking /nix/store/f39gwg6ysh3kdc7iv4mgvp1mb36lzqkk-falkon-3.0.1/lib/libFalkonPrivate.so.3.0.1
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f39gwg6ysh3kdc7iv4mgvp1mb36lzqkk-falkon-3.0.1/lib  /nix/store/f39gwg6ysh3kdc7iv4mgvp1mb36lzqkk-falkon-3.0.1/bin
patching script interpreter paths in /nix/store/f39gwg6ysh3kdc7iv4mgvp1mb36lzqkk-falkon-3.0.1
checking for references to /build in /nix/store/f39gwg6ysh3kdc7iv4mgvp1mb36lzqkk-falkon-3.0.1...
postPatchMkspecs
postPatchMkspecs
/nix/store/f39gwg6ysh3kdc7iv4mgvp1mb36lzqkk-falkon-3.0.1
```
