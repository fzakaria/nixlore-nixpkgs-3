From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add dependencies of repology
Date: Sun, 27 May 2018 15:30:39 +0000
Message-ID: <41118.c392339710@nixpkgs.nixlore.dev>
In-Reply-To: <41118@nixpkgs.nixlore.dev>
References: <41118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41118#issuecomment-392339710
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41118&attempt_id=967b03c4-282d-4f73-9544-4e5b1fffb1c6)

Attempted: libversion

Partial log (click to expand)
```
-- Installing: /nix/store/w20hnpng0gaww9i8gxz9yghzy4iyvc3c-libversion-2.6.0/lib/libversion.0.dylib
-- Installing: /nix/store/w20hnpng0gaww9i8gxz9yghzy4iyvc3c-libversion-2.6.0/lib/libversion.dylib
-- Installing: /nix/store/w20hnpng0gaww9i8gxz9yghzy4iyvc3c-libversion-2.6.0/lib/libversion.a
-- Installing: /nix/store/w20hnpng0gaww9i8gxz9yghzy4iyvc3c-libversion-2.6.0/lib/pkgconfig/libversion.pc
-- Installing: /nix/store/w20hnpng0gaww9i8gxz9yghzy4iyvc3c-libversion-2.6.0/bin/version_compare
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/w20hnpng0gaww9i8gxz9yghzy4iyvc3c-libversion-2.6.0/lib  /nix/store/w20hnpng0gaww9i8gxz9yghzy4iyvc3c-libversion-2.6.0/bin
patching script interpreter paths in /nix/store/w20hnpng0gaww9i8gxz9yghzy4iyvc3c-libversion-2.6.0
/nix/store/w20hnpng0gaww9i8gxz9yghzy4iyvc3c-libversion-2.6.0
```
