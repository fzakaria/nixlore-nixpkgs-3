From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_libical:_2.0.0_=E2=86=92_3.0.3?=
Date: Fri, 29 Jun 2018 13:24:58 +0000
Message-ID: <42762.c401353172@nixpkgs.nixlore.dev>
In-Reply-To: <42762@nixpkgs.nixlore.dev>
References: <42762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42762#issuecomment-401353172
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42762&attempt_id=74e8ffad-9090-4b8a-b7b5-11edcc62d19c)

Attempted: gnome3.california, libical

Partial log (click to expand)
```
[1815/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/WebCoreSupport/WebNotificationClient.cpp.o
[1816/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/Geolocation/WebGeolocationManager.cpp.o
[1817/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/Plugins/Netscape/NPRuntimeObjectMap.cpp.o
[1818/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/WebProcess/WebCoreSupport/WebDiagnosticLoggingClient.cpp.o
building of '/nix/store/10sw0np7hcjasz253dcxynd55q1b4asa-webkitgtk-2.20.3.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/lxlh2mspbd8h46nxfm1x28lvwbqbpa56-gnome-online-accounts-3.28.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f892g3mqw7j2favhfab9dyx5qpixn7lp-libgdata-0.17.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jrl46c527xvjx1gpgl0p4c6zq9ldd6qg-evolution-data-server-3.28.3.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/s4pnwn0pfwbhmhs973ph336vh6fjkzyq-california-0.4.0.drv': 3 dependencies couldn't be built
error: build of '/nix/store/s4pnwn0pfwbhmhs973ph336vh6fjkzyq-california-0.4.0.drv' failed
```
