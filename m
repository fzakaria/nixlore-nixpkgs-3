From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-blosc: 1.11.3 -> 1.14.3
Date: Thu, 14 Jun 2018 19:56:17 +0000
Message-ID: <42036.c397419051@nixpkgs.nixlore.dev>
In-Reply-To: <42036@nixpkgs.nixlore.dev>
References: <42036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42036#issuecomment-397419051
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42036&attempt_id=646d39da-e442-4f85-b290-b531e38d9d89)

Attempted: c-blosc

Partial log (click to expand)
```
-- Installing: /nix/store/jp9krxfvqdai2xfi4fi5880gfnr7iahj-c-blosc-1.14.3/include/blosc-export.h
-- Installing: /nix/store/jp9krxfvqdai2xfi4fi5880gfnr7iahj-c-blosc-1.14.3/lib/libblosc.1.14.3.dylib
-- Installing: /nix/store/jp9krxfvqdai2xfi4fi5880gfnr7iahj-c-blosc-1.14.3/lib/libblosc.1.dylib
-- Installing: /nix/store/jp9krxfvqdai2xfi4fi5880gfnr7iahj-c-blosc-1.14.3/lib/libblosc.dylib
-- Installing: /nix/store/jp9krxfvqdai2xfi4fi5880gfnr7iahj-c-blosc-1.14.3/lib/libblosc.a
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jp9krxfvqdai2xfi4fi5880gfnr7iahj-c-blosc-1.14.3/lib
patching script interpreter paths in /nix/store/jp9krxfvqdai2xfi4fi5880gfnr7iahj-c-blosc-1.14.3
/nix/store/jp9krxfvqdai2xfi4fi5880gfnr7iahj-c-blosc-1.14.3
```
