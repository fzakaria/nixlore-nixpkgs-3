From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: Setup default macOS flags
Date: Wed, 14 Mar 2018 20:04:47 +0000
Message-ID: <37015.c373156561@nixpkgs.nixlore.dev>
In-Reply-To: <37015@nixpkgs.nixlore.dev>
References: <37015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37015#issuecomment-373156561
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37015&attempt_id=95382ff6-e09b-435d-a057-f984df98d080)

Attempted: cmake

Partial log (click to expand)
```
shrinking /nix/store/8jnxz9hwpyxpjv5flsd0znqvz76rmc9h-cmake-3.10.2/bin/cpack
shrinking /nix/store/8jnxz9hwpyxpjv5flsd0znqvz76rmc9h-cmake-3.10.2/bin/ctest
shrinking /nix/store/8jnxz9hwpyxpjv5flsd0znqvz76rmc9h-cmake-3.10.2/bin/cmake
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8jnxz9hwpyxpjv5flsd0znqvz76rmc9h-cmake-3.10.2/bin
patching script interpreter paths in /nix/store/8jnxz9hwpyxpjv5flsd0znqvz76rmc9h-cmake-3.10.2
/nix/store/8jnxz9hwpyxpjv5flsd0znqvz76rmc9h-cmake-3.10.2/share/cmake-3.10/Modules/CPack.STGZ_Header.sh.in: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/8jnxz9hwpyxpjv5flsd0znqvz76rmc9h-cmake-3.10.2/share/cmake-3.10/Modules/Squish4RunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/8jnxz9hwpyxpjv5flsd0znqvz76rmc9h-cmake-3.10.2/share/cmake-3.10/Modules/SquishRunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/8jnxz9hwpyxpjv5flsd0znqvz76rmc9h-cmake-3.10.2...
```
