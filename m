From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] webkitgtk: Fix webkitgtk for macOS
Date: Tue, 02 Jan 2018 16:25:38 +0000
Message-ID: <33307.r86179133@nixpkgs.nixlore.dev>
In-Reply-To: <33307@nixpkgs.nixlore.dev>
References: <33307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33307#pullrequestreview-86179133
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
[ 39%] Building CXX object Source/WebCore/CMakeFiles/WebCoreDerivedSources.dir/__/__/DerivedSources/WebCore/MathMLNames.cpp.o
[ 39%] Building CXX object Source/WebCore/CMakeFiles/WebCoreDerivedSources.dir/__/__/DerivedSources/WebCore/XLinkNames.cpp.o
[ 40%] Building CXX object Source/WebCore/CMakeFiles/WebCoreDerivedSources.dir/__/__/DerivedSources/WebCore/JSSVGElementWrapperFactory.cpp.o
[ 40%] Building CXX object Source/WebCore/CMakeFiles/WebCoreDerivedSources.dir/__/__/DerivedSources/WebCore/SVGElementFactory.cpp.o
[ 40%] Building CXX object Source/WebCore/CMakeFiles/WebCoreDerivedSources.dir/__/__/DerivedSources/WebCore/SVGNames.cpp.o
[ 40%] Building CXX object Source/WebCore/CMakeFiles/WebCoreDerivedSources.dir/__/__/DerivedSources/WebCore/MathMLElementFactory.cpp.o
[ 40%] Building CXX object Source/WebCore/CMakeFiles/WebCoreDerivedSources.dir/__/__/DerivedSources/WebCore/XMLNSNames.cpp.o
[ 40%] Building CXX object Source/WebCore/CMakeFiles/WebCoreDerivedSources.dir/__/__/DerivedSources/WebCore/XMLNames.cpp.o
building of '/nix/store/5kx1hwh6salag7h86krxzk83rsjdik3z-webkitgtk-2.18.4.drv' timed out after 3600 seconds
error: build of '/nix/store/5kx1hwh6salag7h86krxzk83rsjdik3z-webkitgtk-2.18.4.drv' failed
```
