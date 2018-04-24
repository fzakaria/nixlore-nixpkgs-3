From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Various GNOME updates
Date: Tue, 24 Apr 2018 14:23:28 +0000
Message-ID: <39402.c383950895@nixpkgs.nixlore.dev>
In-Reply-To: <39402@nixpkgs.nixlore.dev>
References: <39402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39402#issuecomment-383950895
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39402&attempt_id=57933991-0352-49cd-bbc9-5e714f6cf4f5)

Attempted: gnome3.epiphany, gnome3.sushi, libhttpseverywhere, orca

Partial log (click to expand)
```
[1831/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/WebCoreSupport/WebSearchPopupMenu.cpp.o
[1832/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/UIProcess/API/C/WKResourceCacheManager.cpp.o
[1833/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/__/__/DerivedSources/WebKit/NetworkRTCMonitorMessageReceiver.cpp.o
[1834/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/WebCoreSupport/WebPopupMenu.cpp.o
[1835/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/__/__/DerivedSources/WebKit/NetworkRTCProviderMessageReceiver.cpp.o
[1836/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/InjectedBundle/API/c/WKBundleHitTestResult.cpp.o
building of '/nix/store/r1dgvab7bcdkx1li9mq77p3pniibhq2n-webkitgtk-2.20.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/53gkjgwq4kf8nnjfbhh8k58189aq3spb-epiphany-3.28.1.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jqnzclqmlkmy5dkpni409wa1r7y33k66-sushi-3.28.3.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/4l3w7v2nsw78qr125fb3mzr0xj4jqqql-orca-3.28.1.drv', '/nix/store/53gkjgwq4kf8nnjfbhh8k58189aq3spb-epiphany-3.28.1.1.drv', '/nix/store/jqnzclqmlkmy5dkpni409wa1r7y33k66-sushi-3.28.3.drv' failed
```
