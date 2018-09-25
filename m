From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cb2bib: 1.9.8 -> 1.9.9
Date: Tue, 25 Sep 2018 15:45:43 +0000
Message-ID: <47338.c424396748@nixpkgs.nixlore.dev>
In-Reply-To: <47338@nixpkgs.nixlore.dev>
References: <47338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47338#issuecomment-424396748
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47338&attempt_id=93d42a9f-2662-4988-8c34-94c3b2fb5d81)

Attempted: cb2bib

Partial log (click to expand)
```
  Source/cmake/WebKitCommon.cmake:50 (include)
  CMakeLists.txt:137 (include)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-qtwebkit-5.212-alpha-01-26-2018.drv-0/source/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-qtwebkit-5.212-alpha-01-26-2018.drv-0/source/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/bjq49yyvwpl1xz1xan166qp248xgr1i0-qtwebkit-5.212-alpha-01-26-2018.drv' failed with exit code 1
cannot build derivation '/nix/store/j1p58wl2i2acwcyaa4awxm8sdp3xrd9w-cb2bib-1.9.9.drv': 2 dependencies couldn't be built
error: build of '/nix/store/j1p58wl2i2acwcyaa4awxm8sdp3xrd9w-cb2bib-1.9.9.drv' failed
```
