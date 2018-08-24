From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kexi: Fixes build with QT5.11
Date: Fri, 24 Aug 2018 18:56:09 +0000
Message-ID: <45589.c415851215@nixpkgs.nixlore.dev>
In-Reply-To: <45589@nixpkgs.nixlore.dev>
References: <45589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45589#issuecomment-415851215
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45589&attempt_id=b7eb15cc-6bd6-410d-a06c-a955c1c3e251)

Attempted: kexi

Partial log (click to expand)
```
[ 48%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/html/BaseCheckableInputType.cpp.o
[ 48%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/html/HiddenInputType.cpp.o
[ 48%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/html/ImageData.cpp.o
[ 48%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/html/ImageDocument.cpp.o
[ 48%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/html/ImageInputType.cpp.o
building of '/nix/store/4dcc0qp8l11bwmb0kpb9jjlq9xzb5wvh-qtwebkit-5.212-alpha-01-26-2018.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/jai9ix3p6nlmrj2ry8hc61ai2jawhr00-marble-18.04.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v7kfxb1z7xlg3csx4pi2w5bplyv01bbz-kreport-3.1.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/w0wkpghz0fqqf4pi8821hr9lcp8kiibd-kexi-3.1.0.drv': 3 dependencies couldn't be built
error: build of '/nix/store/w0wkpghz0fqqf4pi8821hr9lcp8kiibd-kexi-3.1.0.drv' failed
```
