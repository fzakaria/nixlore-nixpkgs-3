From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copyq: 3.3.1 -> 3.5.0
Date: Sun, 17 Jun 2018 19:19:09 +0000
Message-ID: <42100.c397900190@nixpkgs.nixlore.dev>
In-Reply-To: <42100@nixpkgs.nixlore.dev>
References: <42100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42100#issuecomment-397900190
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42100&attempt_id=602fb22d-afdc-41db-b253-dc1f4b2ac7ec)

Attempted: copyq

Partial log (click to expand)
```
[ 66%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/qt/URLQt.cpp.o
[ 66%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/qt/UserAgentQt.cpp.o
[ 66%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/qt/WidgetQt.cpp.o
[ 66%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/text/Hyphenation.cpp.o
[ 66%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/text/LocaleICU.cpp.o
[ 66%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/qt/DeviceMotionProviderQt.cpp.o
[ 66%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/qt/DeviceMotionClientQt.cpp.o
building of '/nix/store/qqjz1bn74xl36hi9g2dax57nv9sqn918-qtwebkit-5.212-alpha-01-26-2018.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/094gh4f153r7xfidwjdrsakks1zgp3qx-CopyQ-3.4.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/094gh4f153r7xfidwjdrsakks1zgp3qx-CopyQ-3.4.0.drv' failed
```
