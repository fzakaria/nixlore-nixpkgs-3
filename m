From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cura: 3.2.1 -> 3.3.1
Date: Sun, 10 Jun 2018 10:19:28 +0000
Message-ID: <41623.c396037634@nixpkgs.nixlore.dev>
In-Reply-To: <41623@nixpkgs.nixlore.dev>
References: <41623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41623#issuecomment-396037634
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41623&attempt_id=15c7c364-e549-4c5f-a520-51a1d4695838)

Attempted: python3.pkgs.libarcus

Partial log (click to expand)
```
-- Installing: /nix/store/hh5qkl4vv6bj6gi8f87mg51lynlisclx-libarcus-3.3.0/lib/cmake/Arcus/ArcusConfigVersion.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hh5qkl4vv6bj6gi8f87mg51lynlisclx-libarcus-3.3.0
shrinking /nix/store/hh5qkl4vv6bj6gi8f87mg51lynlisclx-libarcus-3.3.0/lib/python3.6/site-packages/Arcus.so
shrinking /nix/store/hh5qkl4vv6bj6gi8f87mg51lynlisclx-libarcus-3.3.0/lib/libArcus.so.1.1.0
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hh5qkl4vv6bj6gi8f87mg51lynlisclx-libarcus-3.3.0/lib
patching script interpreter paths in /nix/store/hh5qkl4vv6bj6gi8f87mg51lynlisclx-libarcus-3.3.0
checking for references to /build in /nix/store/hh5qkl4vv6bj6gi8f87mg51lynlisclx-libarcus-3.3.0...
/nix/store/hh5qkl4vv6bj6gi8f87mg51lynlisclx-libarcus-3.3.0
```
