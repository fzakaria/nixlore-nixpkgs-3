From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libraw: 0.18.7 -> 0.18.11 [18.03]
Date: Sat, 12 May 2018 15:46:37 +0000
Message-ID: <40402.c388563838@nixpkgs.nixlore.dev>
In-Reply-To: <40402@nixpkgs.nixlore.dev>
References: <40402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40402#issuecomment-388563838
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40402&attempt_id=d2a86400-1e83-456e-a28e-8354a24ff0fd)

Attempted: shotwell

Partial log (click to expand)
```
[1682/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/UIProcess/Notifications/WebNotification.cpp.o
[1683/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/UIProcess/API/C/WKTextChecker.cpp.o
[1684/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/UIProcess/API/C/WKPageConfigurationRef.cpp.o
[1685/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/UIProcess/ProcessAssertion.cpp.o
[1686/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/UIProcess/Launcher/ProcessLauncher.cpp.o
building of '/nix/store/3hhn75x4kvkk4wl7lvn9fnynqynl01ax-webkitgtk-2.20.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wjs7aip8qbgnqvrfqpgsagqn7b8hf41i-gnome-online-accounts-3.26.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/g3nm37bcsi867mk084vs4nfk875b7dl5-libgdata-0.17.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/53j1q3pbxgdxgq08ya9fw0sk2skvr1v3-shotwell-0.27.4.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/53j1q3pbxgdxgq08ya9fw0sk2skvr1v3-shotwell-0.27.4.drv' failed
```
