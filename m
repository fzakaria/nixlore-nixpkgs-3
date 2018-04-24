From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Various GNOME updates
Date: Tue, 24 Apr 2018 13:23:26 +0000
Message-ID: <39402.c383928542@nixpkgs.nixlore.dev>
In-Reply-To: <39402@nixpkgs.nixlore.dev>
References: <39402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39402#issuecomment-383928542
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39402&attempt_id=e3141a2d-f0d2-4310-81d5-b98293170836)

Attempted: gnome3.epiphany, gnome3.sushi, libhttpseverywhere, orca

Partial log (click to expand)
```
[1947/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/WebPage/WebInspector.cpp.o
[1948/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/Shared/API/glib/WebKitContextMenuItem.cpp.o
[1949/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/Databases/WebDatabaseProvider.cpp.o
[1950/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/Shared/API/glib/WebKitURIRequest.cpp.o
[1951/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/WebStorage/StorageNamespaceImpl.cpp.o
[1952/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/WebCoreSupport/WebGeolocationClient.cpp.o
building of '/nix/store/r1dgvab7bcdkx1li9mq77p3pniibhq2n-webkitgtk-2.20.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/53gkjgwq4kf8nnjfbhh8k58189aq3spb-epiphany-3.28.1.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jqnzclqmlkmy5dkpni409wa1r7y33k66-sushi-3.28.3.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/4l3w7v2nsw78qr125fb3mzr0xj4jqqql-orca-3.28.1.drv', '/nix/store/53gkjgwq4kf8nnjfbhh8k58189aq3spb-epiphany-3.28.1.1.drv', '/nix/store/jqnzclqmlkmy5dkpni409wa1r7y33k66-sushi-3.28.3.drv' failed
```
