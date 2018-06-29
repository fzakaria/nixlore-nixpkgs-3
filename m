From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_libical:_2.0.0_=E2=86=92_3.0.3?=
Date: Fri, 29 Jun 2018 12:22:10 +0000
Message-ID: <42762.c401338006@nixpkgs.nixlore.dev>
In-Reply-To: <42762@nixpkgs.nixlore.dev>
References: <42762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42762#issuecomment-401338006
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42762&attempt_id=2a2a932d-5db5-407c-b8d3-f32305f4ffa6)

Attempted: gnome3.california, libical

Partial log (click to expand)
```
[1425/2152] Building CXX object Source/WebCore/CMakeFiles/WebCoreTestSupport.dir/testing/MockGamepadProvider.cpp.o
[1426/2152] Building CXX object Source/WebCore/CMakeFiles/WebCoreTestSupport.dir/testing/MockPageOverlay.cpp.o
[1427/2152] Building CXX object Source/WebCore/CMakeFiles/WebCoreTestSupport.dir/__/__/DerivedSources/WebCore/JSInternals.cpp.o
[1428/2152] Building CXX object Source/WebCore/CMakeFiles/WebCoreTestSupport.dir/testing/MockPageOverlayClient.cpp.o
building of '/nix/store/xy2jpr4cmhbda0b8j3k7b8apwp79s8n6-webkitgtk-2.20.3.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/iwgqm6537savhh1ydsqd8j43i65fvv38-gnome-online-accounts-3.28.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/avwrww65hy8sy3df7km82dfdqq1yagyr-libgdata-0.17.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xwzx2d88j71s14rn35wxqqjqqk0h6v37-evolution-data-server-3.28.3.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/9rxnm4gfsl4d91kgj1razxnm6ygf953c-california-0.4.0.drv': 3 dependencies couldn't be built
error: build of '/nix/store/9rxnm4gfsl4d91kgj1razxnm6ygf953c-california-0.4.0.drv' failed
```
