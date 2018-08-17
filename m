From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncloud-client: 2.4.2 -> 2.4.3
Date: Fri, 17 Aug 2018 04:07:19 +0000
Message-ID: <45178.c413751927@nixpkgs.nixlore.dev>
In-Reply-To: <45178@nixpkgs.nixlore.dev>
References: <45178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45178#issuecomment-413751927
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45178&attempt_id=decd7bff-5d57-4e69-b9d6-ec207314035e)

Attempted: owncloud-client

Partial log (click to expand)
```
  Source/cmake/WebKitCommon.cmake:50 (include)
  CMakeLists.txt:137 (include)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-qtwebkit-5.212-alpha-01-26-2018.drv-0/source/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-qtwebkit-5.212-alpha-01-26-2018.drv-0/source/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/z6xdvpp1iz9ighsgcmxpzichyyw2xinq-qtwebkit-5.212-alpha-01-26-2018.drv' failed with exit code 1
cannot build derivation '/nix/store/40hq04lqaxz5700bac0r097kib6ks17c-owncloud-client-2.4.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/40hq04lqaxz5700bac0r097kib6ks17c-owncloud-client-2.4.3.drv' failed
```
