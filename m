From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jshint: depend on phantomjs2
Date: Tue, 02 Oct 2018 17:23:14 +0000
Message-ID: <47666.c426359155@nixpkgs.nixlore.dev>
In-Reply-To: <47666@nixpkgs.nixlore.dev>
References: <47666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47666#issuecomment-426359155
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47666&attempt_id=c2fa9eaa-82eb-4230-ba9b-5ed046262996)

Attempted: nodePackages.jshint

Partial log (click to expand)
```
  CMakeLists.txt:137 (include)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-qtwebkit-5.212-alpha-01-26-2018.drv-0/source/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-qtwebkit-5.212-alpha-01-26-2018.drv-0/source/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/4mas5gy08ifjh0cvxkay89fwwkra5xjz-qtwebkit-5.212-alpha-01-26-2018.drv' failed with exit code 1
cannot build derivation '/nix/store/j1jxj6h29l7rvl8ndpbg3xwxa04c8b2y-phantomjs-2.1.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mkgy4wjv6qxd1mn2irdsqlvi2im0yd3h-node-jshint-2.9.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/mkgy4wjv6qxd1mn2irdsqlvi2im0yd3h-node-jshint-2.9.6.drv' failed
```
