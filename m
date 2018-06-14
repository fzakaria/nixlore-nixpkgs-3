From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balsa: 2.5.5 -> 2.5.6
Date: Thu, 14 Jun 2018 23:03:01 +0000
Message-ID: <42054.c397464141@nixpkgs.nixlore.dev>
In-Reply-To: <42054@nixpkgs.nixlore.dev>
References: <42054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42054#issuecomment-397464141
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42054&attempt_id=36cb452e-b3f2-4401-93c5-28887a04788d)

Attempted: balsa

Partial log (click to expand)
```
[1416/2152] Building CXX object Source/WebCore/CMakeFiles/WebCoreTestSupport.dir/testing/ServiceWorkerInternals.cpp.o
[1417/2152] Building CXX object Source/WebCore/CMakeFiles/WebCoreTestSupport.dir/__/__/DerivedSources/WebCore/JSGCObservation.cpp.o
[1418/2152] Building CXX object Source/WebCore/CMakeFiles/WebCoreTestSupport.dir/__/__/DerivedSources/WebCore/JSInternalSettings.cpp.o
[1419/2152] Building CXX object Source/WebCore/CMakeFiles/WebCoreTestSupport.dir/testing/js/WebCoreTestSupport.cpp.o
[1420/2152] Building CXX object Source/WebCore/CMakeFiles/WebCoreTestSupport.dir/__/__/DerivedSources/WebCore/JSMallocStatistics.cpp.o
[1421/2152] Building CXX object Source/WebCore/CMakeFiles/WebCoreTestSupport.dir/__/__/DerivedSources/WebCore/JSMockCDMFactory.cpp.o
[1422/2152] Building CXX object Source/WebCore/CMakeFiles/WebCoreTestSupport.dir/__/__/DerivedSources/WebCore/JSMemoryInfo.cpp.o
building of '/nix/store/8halljkq32pghl0wnxrzvwh326xp54jg-webkitgtk-2.20.3.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/77q0g6w60sa5mv60lgwar6fxfrgg1142-balsa-2.5.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/77q0g6w60sa5mv60lgwar6fxfrgg1142-balsa-2.5.6.drv' failed
```
