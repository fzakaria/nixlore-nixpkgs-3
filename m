From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: 19.9 -> 19.10
Date: Fri, 20 Apr 2018 14:43:40 +0000
Message-ID: <39255.c383119027@nixpkgs.nixlore.dev>
In-Reply-To: <39255@nixpkgs.nixlore.dev>
References: <39255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39255#issuecomment-383119027
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39255&attempt_id=2d7c75fc-fb0b-465c-9003-ac6a059088c4)

Attempted: dlib

Partial log (click to expand)
```
-- Installing: /nix/store/gbvhqvgfncin1fdkv5v49v6szwykv7hi-dlib-19.10/lib/cmake/dlib/dlibConfig.cmake
-- Installing: /nix/store/gbvhqvgfncin1fdkv5v49v6szwykv7hi-dlib-19.10/lib/cmake/dlib/dlibConfigVersion.cmake
-- Installing: /nix/store/gbvhqvgfncin1fdkv5v49v6szwykv7hi-dlib-19.10/lib/pkgconfig/dlib-1.pc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gbvhqvgfncin1fdkv5v49v6szwykv7hi-dlib-19.10
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gbvhqvgfncin1fdkv5v49v6szwykv7hi-dlib-19.10/lib
patching script interpreter paths in /nix/store/gbvhqvgfncin1fdkv5v49v6szwykv7hi-dlib-19.10
checking for references to /build in /nix/store/gbvhqvgfncin1fdkv5v49v6szwykv7hi-dlib-19.10...
/nix/store/gbvhqvgfncin1fdkv5v49v6szwykv7hi-dlib-19.10
```
