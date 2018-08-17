From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostwriter: 1.7.2 -> 1.7.3
Date: Fri, 17 Aug 2018 10:17:48 +0000
Message-ID: <45231.c413822543@nixpkgs.nixlore.dev>
In-Reply-To: <45231@nixpkgs.nixlore.dev>
References: <45231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45231#issuecomment-413822543
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45231&attempt_id=64e61b60-d979-4880-a9c7-2b161b556987)

Attempted: ghostwriter

Partial log (click to expand)
```
  Source/cmake/WebKitCommon.cmake:50 (include)
  CMakeLists.txt:137 (include)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-qtwebkit-5.212-alpha-01-26-2018.drv-0/source/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-qtwebkit-5.212-alpha-01-26-2018.drv-0/source/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/z6xdvpp1iz9ighsgcmxpzichyyw2xinq-qtwebkit-5.212-alpha-01-26-2018.drv' failed with exit code 1
cannot build derivation '/nix/store/117vikh5f687cw3l7jqcx1shd70k4ghk-ghostwriter-1.7.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/117vikh5f687cw3l7jqcx1shd70k4ghk-ghostwriter-1.7.3.drv' failed
```
