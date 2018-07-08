From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.libopenshot-audio: 0.1.5 -> 0.1.6
Date: Sun, 08 Jul 2018 22:58:39 +0000
Message-ID: <42985.c403323910@nixpkgs.nixlore.dev>
In-Reply-To: <42985@nixpkgs.nixlore.dev>
References: <42985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42985#issuecomment-403323910
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42985&attempt_id=71880574-052a-485a-8d79-9a9b19b3d058)

Attempted: openshot-qt

Partial log (click to expand)
```
[  6%] Building CXX object Tools/TestWebKitAPI/CMakeFiles/TestWTF.dir/Tests/WTF/SaturatedArithmeticOperations.cpp.o
[  6%] Building CXX object Tools/TestWebKitAPI/CMakeFiles/TestWTF.dir/Tests/WTF/StringView.cpp.o
[  6%] Building CXX object Tools/TestWebKitAPI/CMakeFiles/TestWTF.dir/Tests/WTF/TemporaryChange.cpp.o
[  7%] Building CXX object Tools/TestWebKitAPI/CMakeFiles/TestWTF.dir/Tests/WTF/WorkQueue.cpp.o
[  7%] Building CXX object Tools/TestWebKitAPI/CMakeFiles/TestWTF.dir/Tests/WTF/WTFString.cpp.o
[  7%] Building CXX object Tools/TestWebKitAPI/CMakeFiles/TestWTF.dir/Tests/WTF/Vector.cpp.o
building of '/nix/store/93fzirkkdm3s4wjhx8930ichg76fhsp3-qtwebkit-5.212-alpha-01-26-2018.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/9zbi6ghmz0lccb4gv6f5v75rvs68s12j-python3.6-PyQt-5.10.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8rzc1fbcbckpi5bqbrwj55mqn8s6sry9-openshot-qt-2.4.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/8rzc1fbcbckpi5bqbrwj55mqn8s6sry9-openshot-qt-2.4.2.drv' failed
```
