From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balsa: 2.5.5 -> 2.5.6
Date: Mon, 18 Jun 2018 22:15:14 +0000
Message-ID: <42054.c398212687@nixpkgs.nixlore.dev>
In-Reply-To: <42054@nixpkgs.nixlore.dev>
References: <42054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42054#issuecomment-398212687
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42054&attempt_id=f51aad42-e121-4481-84eb-7dcd9c510930)

Attempted: balsa

Partial log (click to expand)
```
[1840/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/WebPage/WebBackForwardListProxy.cpp.o
[1841/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/WebCoreSupport/WebPerformanceLoggingClient.cpp.o
[1842/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/UIProcess/API/APIHitTestResult.cpp.o
[1843/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/UIProcess/WebCookieManagerProxyClient.cpp.o
[1844/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/__/__/DerivedSources/webkit2gtk/webkit2/WebKitWebProcessEnumTypes.cpp.o
[1845/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/UIProcess/API/C/WKNavigationDataRef.cpp.o
[1846/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/__/__/DerivedSources/webkit2gtk/webkit2/WebKitEnumTypes.cpp.o
building of '/nix/store/8xrc3gig87ivcjcnmlv9ks6pjavk0k2m-webkitgtk-2.20.3.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/5hbnl4mqkri089kh0qxd5l16d1njd38c-balsa-2.5.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/5hbnl4mqkri089kh0qxd5l16d1njd38c-balsa-2.5.6.drv' failed
```
