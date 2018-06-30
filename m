From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eolie: 0.9.16 -> 0.9.35
Date: Sat, 30 Jun 2018 14:22:34 +0000
Message-ID: <42813.c401544311@nixpkgs.nixlore.dev>
In-Reply-To: <42813@nixpkgs.nixlore.dev>
References: <42813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42813#issuecomment-401544311
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42813&attempt_id=c1926b8d-38d3-4085-837b-3c1cae1bb50a)

Attempted: eolie

Partial log (click to expand)
```
[1856/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/WebPage/FindController.cpp.o
[1857/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/WebCoreSupport/WebEditorClient.cpp.o
[1858/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/__/__/DerivedSources/WebKit/RemoteWebInspectorProxyMessageReceiver.cpp.o
[1859/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/Plugins/Netscape/NetscapePlugin.cpp.o
[1860/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/WebCoreSupport/WebFrameLoaderClient.cpp.o
[1861/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/__/__/DerivedSources/WebKit/NPObjectMessageReceiverMessageReceiver.cpp.o
[1862/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/Shared/WebCoreArgumentCoders.cpp.o
building of '/nix/store/7ysq3i94m9abg6ck12hw5jc3vrqhv7dh-webkitgtk-2.20.3.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/3y6bf0z9wk0n4g0qy58d2dsf94lvkjpy-eolie-0.9.35.drv': 1 dependencies couldn't be built
error: build of '/nix/store/3y6bf0z9wk0n4g0qy58d2dsf94lvkjpy-eolie-0.9.35.drv' failed
```
