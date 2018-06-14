From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: 2.20.2 -> 2.20.3
Date: Thu, 14 Jun 2018 19:47:24 +0000
Message-ID: <42031.c397416612@nixpkgs.nixlore.dev>
In-Reply-To: <42031@nixpkgs.nixlore.dev>
References: <42031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42031#issuecomment-397416612
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42031&attempt_id=7b60d897-8530-405b-83ad-0215dd069482)

Attempted: webkitgtk

Partial log (click to expand)
```
[1314/2152] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/unified-sources/UnifiedSource405.cpp.o
[1315/2152] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/unified-sources/UnifiedSource428.cpp.o
[1316/2152] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/unified-sources/UnifiedSource403.cpp.o
[1317/2152] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/unified-sources/UnifiedSource441.cpp.o
[1318/2152] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/unified-sources/UnifiedSource432.cpp.o
[1319/2152] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/unified-sources/UnifiedSource430.cpp.o
[1320/2152] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/unified-sources/UnifiedSource438.cpp.o
[1321/2152] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/unified-sources/UnifiedSource427.cpp.o
building of '/nix/store/z4b5wk4mkyibgmd3nzwn9b1fyddsb4zc-webkitgtk-2.20.3.drv' timed out after 3600 seconds
error: build of '/nix/store/z4b5wk4mkyibgmd3nzwn9b1fyddsb4zc-webkitgtk-2.20.3.drv' failed
```
