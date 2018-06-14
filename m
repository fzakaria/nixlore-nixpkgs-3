From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: 2.20.2 -> 2.20.3
Date: Thu, 14 Jun 2018 19:56:13 +0000
Message-ID: <42031.c397419029@nixpkgs.nixlore.dev>
In-Reply-To: <42031@nixpkgs.nixlore.dev>
References: <42031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42031#issuecomment-397419029
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42031&attempt_id=2c72e565-2e1b-4815-9102-b7d0c21ff7be)

Attempted: webkitgtk

Partial log (click to expand)
```
[1426/2152] Building CXX object Source/WebCore/CMakeFiles/WebCoreTestSupport.dir/testing/MockPageOverlay.cpp.o
[1427/2152] Building CXX object Source/WebCore/CMakeFiles/WebCoreTestSupport.dir/__/__/DerivedSources/WebCore/JSInternals.cpp.o
[1428/2152] Building CXX object Source/WebCore/CMakeFiles/WebCoreTestSupport.dir/testing/MockPageOverlayClient.cpp.o
[1429/2152] Building CXX object Source/WebCore/CMakeFiles/WebCoreTestSupport.dir/__/__/DerivedSources/WebCore/JSTypeConversions.cpp.o
[1430/2152] Building CXX object Source/WebCore/CMakeFiles/WebCoreTestSupport.dir/__/__/DerivedSources/WebCore/JSInternalSettingsGenerated.cpp.o
[1431/2152] Building CXX object Source/WebCore/CMakeFiles/WebCoreTestSupport.dir/__/__/DerivedSources/WebCore/JSMockContentFilterSettings.cpp.o
[1432/2152] Building CXX object Source/WebCore/CMakeFiles/WebCoreTestSupport.dir/testing/Internals.cpp.o
[1433/2152] Building CXX object Source/WebCore/CMakeFiles/WebCoreTestSupport.dir/__/__/DerivedSources/WebCore/JSServiceWorkerInternals.cpp.o
building of '/nix/store/8halljkq32pghl0wnxrzvwh326xp54jg-webkitgtk-2.20.3.drv' timed out after 1800 seconds
error: build of '/nix/store/8halljkq32pghl0wnxrzvwh326xp54jg-webkitgtk-2.20.3.drv' failed
```
