From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoPackage: Dont copy sources to $out
Date: Wed, 11 Jul 2018 13:02:25 +0000
Message-ID: <43328.c404160817@nixpkgs.nixlore.dev>
In-Reply-To: <43328@nixpkgs.nixlore.dev>
References: <43328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43328#issuecomment-404160817
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43328&attempt_id=70485fe3-f39e-4f34-bd06-fbb9edc8cf1a)

Attempted: go-ethereum

Partial log (click to expand)
```
shrinking /nix/store/lzrir76gyihkax7hgncd86h9nk0baxid-go-ethereum-1.8.11-bin/bin/wnode
shrinking /nix/store/lzrir76gyihkax7hgncd86h9nk0baxid-go-ethereum-1.8.11-bin/bin/p2psim
shrinking /nix/store/lzrir76gyihkax7hgncd86h9nk0baxid-go-ethereum-1.8.11-bin/bin/bootnode
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lzrir76gyihkax7hgncd86h9nk0baxid-go-ethereum-1.8.11-bin/bin
patching script interpreter paths in /nix/store/lzrir76gyihkax7hgncd86h9nk0baxid-go-ethereum-1.8.11-bin
checking for references to /build in /nix/store/lzrir76gyihkax7hgncd86h9nk0baxid-go-ethereum-1.8.11-bin...
cannot find section .dynamic
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
/nix/store/lzrir76gyihkax7hgncd86h9nk0baxid-go-ethereum-1.8.11-bin
```
