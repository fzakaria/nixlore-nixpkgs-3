From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: 19.9 -> 19.13
Date: Thu, 14 Jun 2018 00:01:55 +0000
Message-ID: <41953.c397125073@nixpkgs.nixlore.dev>
In-Reply-To: <41953@nixpkgs.nixlore.dev>
References: <41953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41953#issuecomment-397125073
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41953&attempt_id=8ff75528-2a67-4b8b-ad87-fe9c38756435)

Attempted: dlib

Partial log (click to expand)
```
-- Installing: /nix/store/ciry2d3b4ar3hyjc0nydbdpsqf3qf2d0-dlib-19.13/lib/cmake/dlib/dlib-release.cmake
-- Installing: /nix/store/ciry2d3b4ar3hyjc0nydbdpsqf3qf2d0-dlib-19.13/lib/cmake/dlib/dlibConfig.cmake
-- Installing: /nix/store/ciry2d3b4ar3hyjc0nydbdpsqf3qf2d0-dlib-19.13/lib/cmake/dlib/dlibConfigVersion.cmake
-- Installing: /nix/store/ciry2d3b4ar3hyjc0nydbdpsqf3qf2d0-dlib-19.13/lib/pkgconfig/dlib-1.pc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ciry2d3b4ar3hyjc0nydbdpsqf3qf2d0-dlib-19.13
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ciry2d3b4ar3hyjc0nydbdpsqf3qf2d0-dlib-19.13/lib
patching script interpreter paths in /nix/store/ciry2d3b4ar3hyjc0nydbdpsqf3qf2d0-dlib-19.13
checking for references to /build in /nix/store/ciry2d3b4ar3hyjc0nydbdpsqf3qf2d0-dlib-19.13...
```
