From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanomsg: 1.1.2 -> 1.1.3
Date: Thu, 24 May 2018 21:54:11 +0000
Message-ID: <41056.c391877956@nixpkgs.nixlore.dev>
In-Reply-To: <41056@nixpkgs.nixlore.dev>
References: <41056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41056#issuecomment-391877956
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41056&attempt_id=a56f95ce-5ca0-4904-ad0f-8e2b8fbc1f9d)

Attempted: nanomsg

Partial log (click to expand)
```
-- Installing: /nix/store/4d8sxw6dh723qb8vadjwzrj18pxcc1fb-nanomsg-1.1.3/lib/libnanomsg.5.1.0.dylib
-- Installing: /nix/store/4d8sxw6dh723qb8vadjwzrj18pxcc1fb-nanomsg-1.1.3/lib/libnanomsg.5.dylib
-- Installing: /nix/store/4d8sxw6dh723qb8vadjwzrj18pxcc1fb-nanomsg-1.1.3/lib/libnanomsg.dylib
-- Installing: /nix/store/4d8sxw6dh723qb8vadjwzrj18pxcc1fb-nanomsg-1.1.3/lib/cmake/nanomsg/nanomsg-config.cmake
-- Installing: /nix/store/4d8sxw6dh723qb8vadjwzrj18pxcc1fb-nanomsg-1.1.3/lib/cmake/nanomsg/nanomsg-config-release.cmake
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4d8sxw6dh723qb8vadjwzrj18pxcc1fb-nanomsg-1.1.3/lib  /nix/store/4d8sxw6dh723qb8vadjwzrj18pxcc1fb-nanomsg-1.1.3/bin
patching script interpreter paths in /nix/store/4d8sxw6dh723qb8vadjwzrj18pxcc1fb-nanomsg-1.1.3
/nix/store/4d8sxw6dh723qb8vadjwzrj18pxcc1fb-nanomsg-1.1.3
```
