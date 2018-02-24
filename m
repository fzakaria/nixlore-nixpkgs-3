From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gthumb: fixed mime types
Date: Sat, 24 Feb 2018 13:31:52 +0000
Message-ID: <35456.c368228700@nixpkgs.nixlore.dev>
In-Reply-To: <35456@nixpkgs.nixlore.dev>
References: <35456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35456#issuecomment-368228700
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35456&attempt_id=db98c23b-04d8-47ac-8b83-4a6d45e7bf54)

Partial log (click to expand)
```
[ 37%] Building CXX object Source/WebCore/CMakeFiles/WebCoreDerivedSources.dir/__/__/DerivedSources/WebCore/JSSVGForeignObjectElement.cpp.o
[ 37%] Building CXX object Source/WebCore/CMakeFiles/WebCoreDerivedSources.dir/__/__/DerivedSources/WebCore/JSSVGGElement.cpp.o
[ 37%] Building CXX object Source/WebCore/CMakeFiles/WebCoreDerivedSources.dir/__/__/DerivedSources/WebCore/JSSVGGlyphElement.cpp.o
[ 37%] Building CXX object Source/WebCore/CMakeFiles/WebCoreDerivedSources.dir/__/__/DerivedSources/WebCore/JSSVGGlyphRefElement.cpp.o
[ 37%] Building CXX object Source/WebCore/CMakeFiles/WebCoreDerivedSources.dir/__/__/DerivedSources/WebCore/JSSVGGradientElement.cpp.o
[ 37%] Building CXX object Source/WebCore/CMakeFiles/WebCoreDerivedSources.dir/__/__/DerivedSources/WebCore/JSSVGGraphicsElement.cpp.o
[ 37%] Building CXX object Source/WebCore/CMakeFiles/WebCoreDerivedSources.dir/__/__/DerivedSources/WebCore/JSSVGHKernElement.cpp.o
building of '/nix/store/w97rh4yqvkcljgzl705bhhl1v55pq9jd-webkitgtk-2.18.6.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/6dq1q4krix47yrigpibcr76ir7sin8d2-gthumb-3.6.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/6dq1q4krix47yrigpibcr76ir7sin8d2-gthumb-3.6.0.drv' failed
```
