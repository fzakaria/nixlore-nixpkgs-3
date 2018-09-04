From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin-menu: init at 3.3.10
Date: Tue, 04 Sep 2018 01:49:55 +0000
Message-ID: <46022.c418217929@nixpkgs.nixlore.dev>
In-Reply-To: <46022@nixpkgs.nixlore.dev>
References: <46022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46022#issuecomment-418217929
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46022&attempt_id=a4d878fc-a2a1-41d9-828e-cc164d85b2ad)

Attempted: deepin.deepin-menu

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pa0wxqmv0h2jamaqjd040qbjyc4szb4h-deepin-menu-3.3.10
shrinking /nix/store/pa0wxqmv0h2jamaqjd040qbjyc4szb4h-deepin-menu-3.3.10/bin/deepin-menu
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pa0wxqmv0h2jamaqjd040qbjyc4szb4h-deepin-menu-3.3.10/bin
patching script interpreter paths in /nix/store/pa0wxqmv0h2jamaqjd040qbjyc4szb4h-deepin-menu-3.3.10
checking for references to /build in /nix/store/pa0wxqmv0h2jamaqjd040qbjyc4szb4h-deepin-menu-3.3.10...
postPatchMkspecs
/nix/store/pa0wxqmv0h2jamaqjd040qbjyc4szb4h-deepin-menu-3.3.10
```
