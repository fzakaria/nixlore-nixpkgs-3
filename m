From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 2.0.52 -> 2.1.6-beta1, fixes #46599, fixes #45726
Date: Thu, 15 Nov 2018 22:38:15 +0000
Message-ID: <50379.c439216046@nixpkgs.nixlore.dev>
In-Reply-To: <50379@nixpkgs.nixlore.dev>
References: <50379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50379#issuecomment-439216046
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50379&attempt_id=b3411ca2-6670-4cc5-b708-0398ed9790c5)

Attempted: anki

Partial log (click to expand)
```
  CMakeLists.txt:137 (include)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-qtwebkit-5.212-alpha-01-26-2018.drv-0/source/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-qtwebkit-5.212-alpha-01-26-2018.drv-0/source/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/vyy4bhr3qvy2ydwksvz2kc8wm4m78ni4-qtwebkit-5.212-alpha-01-26-2018.drv' failed with exit code 1
cannot build derivation '/nix/store/pf617h0z25khrnxpklpgzj22rk688vfs-python3.6-PyQt-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/j8i9v3r9p95yfhz8rppmibnbjh6pvldl-anki-2.1.6-beta1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/j8i9v3r9p95yfhz8rppmibnbjh6pvldl-anki-2.1.6-beta1.drv' failed
```
