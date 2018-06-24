From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-user-guide: 1.20.0 -> 1.20.1
Date: Sun, 24 Jun 2018 04:34:04 +0000
Message-ID: <42480.c399728309@nixpkgs.nixlore.dev>
In-Reply-To: <42480@nixpkgs.nixlore.dev>
References: <42480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42480#issuecomment-399728309
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42480&attempt_id=254e74bf-e311-4c53-9a5c-fa0545920893)

Attempted: mate.mate-user-guide

Partial log (click to expand)
```
[1744/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/InjectedBundle/InjectedBundleDOMWindowExtension.cpp.o
[1745/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/InjectedBundle/InjectedBundlePageFormClient.cpp.o
[1746/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/Shared/WebPlatformTouchPoint.cpp.o
[1747/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/InjectedBundle/InjectedBundlePageLoaderClient.cpp.o
[1748/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/InjectedBundle/DOM/InjectedBundleFileHandle.cpp.o
[1749/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/FullScreen/WebFullScreenManager.cpp.o
building of '/nix/store/k89cdp455jvgza4vhknls7qa1zh3vh13-webkitgtk-2.20.3.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wabnj5wjaqm7ap1jcn9nnjdwf7ylssb0-yelp-3.28.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2gw5xjq37304ciiimymzyax85mdn1jfa-mate-user-guide-1.20.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2gw5xjq37304ciiimymzyax85mdn1jfa-mate-user-guide-1.20.1.drv' failed
```
