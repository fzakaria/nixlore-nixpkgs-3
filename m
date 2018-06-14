From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] webkitgtk: 2.20.2 -> 2.20.3
Date: Thu, 14 Jun 2018 19:47:42 +0000
Message-ID: <42030.c397416698@nixpkgs.nixlore.dev>
In-Reply-To: <42030@nixpkgs.nixlore.dev>
References: <42030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42030#issuecomment-397416698
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42030&attempt_id=c41c9382-2200-4238-a9ed-86740e118e7c)

Attempted: webkitgtk

Partial log (click to expand)
```
[841/2152] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/graphics/harfbuzz/ComplexTextControllerHarfBuzz.cpp.o
[842/2152] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/JSScreenColorGamut.cpp.o
[843/2152] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/graphics/nicosia/NicosiaPaintingEngineBasic.cpp.o
[844/2152] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/unified-sources/UnifiedSource7.cpp.o
[845/2152] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/WebKitFontFamilyNames.cpp.o
[846/2152] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/unified-sources/UnifiedSource13.cpp.o
[847/2152] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/unified-sources/UnifiedSource8.cpp.o
[848/2152] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/unified-sources/UnifiedSource26.cpp.o
building of '/nix/store/7cnmp2krqrfmfdckrk8y6bdq73gcy4a8-webkitgtk-2.20.3.drv' timed out after 3600 seconds
error: build of '/nix/store/7cnmp2krqrfmfdckrk8y6bdq73gcy4a8-webkitgtk-2.20.3.drv' failed
```
