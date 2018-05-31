From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lz4: 131 -> 1.8.2
Date: Thu, 31 May 2018 02:12:51 +0000
Message-ID: <41293.c393379199@nixpkgs.nixlore.dev>
In-Reply-To: <41293@nixpkgs.nixlore.dev>
References: <41293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41293#issuecomment-393379199
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41293&attempt_id=38d0cd20-15e2-4a2d-acbc-9045988c78ef)

Attempted: lz4

Partial log (click to expand)
```
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fwkl7icclcdy1579gl0ld157wcpp0byd-lz4-1.8.2/lib  /nix/store/fwkl7icclcdy1579gl0ld157wcpp0byd-lz4-1.8.2/bin
patching script interpreter paths in /nix/store/fwkl7icclcdy1579gl0ld157wcpp0byd-lz4-1.8.2
checking for references to /build in /nix/store/fwkl7icclcdy1579gl0ld157wcpp0byd-lz4-1.8.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/h84aivnyj80k79n32hp2gll8w12qn11x-lz4-1.8.2-dev
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h84aivnyj80k79n32hp2gll8w12qn11x-lz4-1.8.2-dev/lib
patching script interpreter paths in /nix/store/h84aivnyj80k79n32hp2gll8w12qn11x-lz4-1.8.2-dev
checking for references to /build in /nix/store/h84aivnyj80k79n32hp2gll8w12qn11x-lz4-1.8.2-dev...
/nix/store/fwkl7icclcdy1579gl0ld157wcpp0byd-lz4-1.8.2
```
