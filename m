From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Tue, 20 Nov 2018 00:40:34 +0000
Message-ID: <50527.c440093999@nixpkgs.nixlore.dev>
In-Reply-To: <50527@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#issuecomment-440093999
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50527&attempt_id=ac00ad72-d125-4e32-954e-ad1d1dba72dd)

Attempted: cmake, meson, ninja

Partial log (click to expand)
```
shrinking /nix/store/2jv92s1gab5v15v9h2vh992xs9wpmwin-cmake-3.12.1/bin/ctest
shrinking /nix/store/2jv92s1gab5v15v9h2vh992xs9wpmwin-cmake-3.12.1/bin/cpack
shrinking /nix/store/2jv92s1gab5v15v9h2vh992xs9wpmwin-cmake-3.12.1/bin/cmake
strip is /nix/store/j13c9z0z495wxdc97if8z451x53m1j25-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2jv92s1gab5v15v9h2vh992xs9wpmwin-cmake-3.12.1/bin
patching script interpreter paths in /nix/store/2jv92s1gab5v15v9h2vh992xs9wpmwin-cmake-3.12.1
/nix/store/2jv92s1gab5v15v9h2vh992xs9wpmwin-cmake-3.12.1/share/cmake-3.12/Modules/SquishRunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/qnp0bgn3icxrwcnnhz4pcjynxbcnxfv9-bash-4.4-p23/bin/sh"
/nix/store/2jv92s1gab5v15v9h2vh992xs9wpmwin-cmake-3.12.1/share/cmake-3.12/Modules/Squish4RunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/qnp0bgn3icxrwcnnhz4pcjynxbcnxfv9-bash-4.4-p23/bin/sh"
/nix/store/2jv92s1gab5v15v9h2vh992xs9wpmwin-cmake-3.12.1/share/cmake-3.12/Modules/CPack.STGZ_Header.sh.in: interpreter directive changed from "/bin/sh" to "/nix/store/qnp0bgn3icxrwcnnhz4pcjynxbcnxfv9-bash-4.4-p23/bin/sh"
checking for references to /build/ in /nix/store/2jv92s1gab5v15v9h2vh992xs9wpmwin-cmake-3.12.1...
```
