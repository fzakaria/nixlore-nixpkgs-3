From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm-format: 0.8.0 -> 0.8.1
Date: Wed, 03 Oct 2018 19:29:53 +0000
Message-ID: <47651.c426768124@nixpkgs.nixlore.dev>
In-Reply-To: <47651@nixpkgs.nixlore.dev>
References: <47651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47651#issuecomment-426768124
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47651&attempt_id=23f49320-66ab-4219-824d-85bf53ab5b7a)

Attempted: elmPackages.elm-format

Partial log (click to expand)
```
Installing library in /nix/store/yawvxrgx1gwn5p1vslwg7b6kb5yd972m-elm-format-0.8.1/lib/ghc-8.2.2/x86_64-osx-ghc-8.2.2/elm-format-0.8.1-7j79M9xPhUa9jLBEDFxezN
Installing executable elm-format in /nix/store/yawvxrgx1gwn5p1vslwg7b6kb5yd972m-elm-format-0.8.1/bin
Warning: The directory
/nix/store/yawvxrgx1gwn5p1vslwg7b6kb5yd972m-elm-format-0.8.1/bin is not in the
system search path.
post-installation fixup
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/yawvxrgx1gwn5p1vslwg7b6kb5yd972m-elm-format-0.8.1/lib  /nix/store/yawvxrgx1gwn5p1vslwg7b6kb5yd972m-elm-format-0.8.1/bin
patching script interpreter paths in /nix/store/yawvxrgx1gwn5p1vslwg7b6kb5yd972m-elm-format-0.8.1
/nix/store/yawvxrgx1gwn5p1vslwg7b6kb5yd972m-elm-format-0.8.1
```
