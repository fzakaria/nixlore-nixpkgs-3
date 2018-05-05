From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liferea: 1.12.2 -> 1.12.3
Date: Sat, 05 May 2018 20:20:02 +0000
Message-ID: <40008.c386832158@nixpkgs.nixlore.dev>
In-Reply-To: <40008@nixpkgs.nixlore.dev>
References: <40008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40008#issuecomment-386832158
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40008&attempt_id=12f33660-639b-4235-8ff1-a65ebdf98370)

Attempted: liferea

Partial log (click to expand)
```
[1806/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/Notifications/NotificationPermissionRequestManager.cpp.o
[1807/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/WebCoreSupport/WebContextMenuClient.cpp.o
[1808/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/WebCoreSupport/WebNotificationClient.cpp.o
[1809/2153] Building C object Source/WebKit/CMakeFiles/WebKit.dir/__/__/DerivedSources/webkit2gtk/WebKitWaylandClientProtocol.c.o
[1810/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/UIProcess/Notifications/WebNotificationManagerProxy.cpp.o
[1811/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/WebPage/WebDocumentLoader.cpp.o
[1812/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/WebPage/LayerTreeHost.cpp.o
building of '/nix/store/ff03n8fmxwia5j41ijrn7pawwapap6x7-webkitgtk-2.20.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/13dxwwgyryxz03iagz4j986czsix9yga-liferea-1.12.3.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/13dxwwgyryxz03iagz4j986czsix9yga-liferea-1.12.3.drv' failed
```
