From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: 19.9 -> 19.10
Date: Thu, 22 Mar 2018 15:27:05 +0000
Message-ID: <37627.c375347560@nixpkgs.nixlore.dev>
In-Reply-To: <37627@nixpkgs.nixlore.dev>
References: <37627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37627#issuecomment-375347560
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37627&attempt_id=cf24490e-e79c-4d34-8a67-6675701bbbd2)

Attempted: dlib

Partial log (click to expand)
```
-- Installing: /nix/store/3h9m66pcyc428v616z3ls200aidd12wz-dlib-19.10/lib/cmake/dlib/dlib-release.cmake
-- Installing: /nix/store/3h9m66pcyc428v616z3ls200aidd12wz-dlib-19.10/lib/cmake/dlib/dlibConfig.cmake
-- Installing: /nix/store/3h9m66pcyc428v616z3ls200aidd12wz-dlib-19.10/lib/cmake/dlib/dlibConfigVersion.cmake
-- Installing: /nix/store/3h9m66pcyc428v616z3ls200aidd12wz-dlib-19.10/lib/pkgconfig/dlib-1.pc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3h9m66pcyc428v616z3ls200aidd12wz-dlib-19.10
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3h9m66pcyc428v616z3ls200aidd12wz-dlib-19.10/lib
patching script interpreter paths in /nix/store/3h9m66pcyc428v616z3ls200aidd12wz-dlib-19.10
checking for references to /build in /nix/store/3h9m66pcyc428v616z3ls200aidd12wz-dlib-19.10...
```
