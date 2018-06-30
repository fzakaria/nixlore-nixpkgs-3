From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eolie: 0.9.16 -> 0.9.35
Date: Sat, 30 Jun 2018 13:22:28 +0000
Message-ID: <42813.c401540977@nixpkgs.nixlore.dev>
In-Reply-To: <42813@nixpkgs.nixlore.dev>
References: <42813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42813#issuecomment-401540977
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42813&attempt_id=bcad844b-5939-4545-8cef-10429773c2bc)

Attempted: eolie

Partial log (click to expand)
```
[1883/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/WebPage/FindController.cpp.o
[1884/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/__/__/DerivedSources/WebKit/WebProcessProxyMessageReceiver.cpp.o
[1885/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/WebPage/WebInspectorInterruptDispatcher.cpp.o
[1886/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/__/__/DerivedSources/WebKit/WebNotificationManagerMessageReceiver.cpp.o
[1887/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/__/__/DerivedSources/WebKit/DownloadProxyMessageReceiver.cpp.o
[1888/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/__/__/DerivedSources/WebKit/WebAutomationSessionProxyMessageReceiver.cpp.o
[1889/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/WebPage/WebFrame.cpp.o
building of '/nix/store/7ysq3i94m9abg6ck12hw5jc3vrqhv7dh-webkitgtk-2.20.3.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/b761xas2l8wmllazx5mhkrc22l31rriv-eolie-0.9.35.drv': 1 dependencies couldn't be built
error: build of '/nix/store/b761xas2l8wmllazx5mhkrc22l31rriv-eolie-0.9.35.drv' failed
```
