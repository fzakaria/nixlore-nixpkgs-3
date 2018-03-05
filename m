From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 1.7.1 -> 1.7.5
Date: Mon, 05 Mar 2018 01:40:56 +0000
Message-ID: <36315.c370286543@nixpkgs.nixlore.dev>
In-Reply-To: <36315@nixpkgs.nixlore.dev>
References: <36315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36315#issuecomment-370286543
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36315&attempt_id=c4bf14e6-2ff2-41fd-8227-72291b3ca66a)

Partial log (click to expand)
```
[ 37%] Building CXX object Source/WebCore/CMakeFiles/WebCoreDerivedSources.dir/__/__/DerivedSources/WebCore/JSSVGPreserveAspectRatio.cpp.o
[ 37%] Building CXX object Source/WebCore/CMakeFiles/WebCoreDerivedSources.dir/__/__/DerivedSources/WebCore/JSSVGStopElement.cpp.o
[ 37%] Building CXX object Source/WebCore/CMakeFiles/WebCoreDerivedSources.dir/__/__/DerivedSources/WebCore/JSSVGStyleElement.cpp.o
[ 37%] Building CXX object Source/WebCore/CMakeFiles/WebCoreDerivedSources.dir/__/__/DerivedSources/WebCore/JSSVGStringList.cpp.o
[ 37%] Building CXX object Source/WebCore/CMakeFiles/WebCoreDerivedSources.dir/__/__/DerivedSources/WebCore/JSSVGSetElement.cpp.o
[ 37%] Building CXX object Source/WebCore/CMakeFiles/WebCoreDerivedSources.dir/__/__/DerivedSources/WebCore/JSSVGSwitchElement.cpp.o
[ 38%] Building CXX object Source/WebCore/CMakeFiles/WebCoreDerivedSources.dir/__/__/DerivedSources/WebCore/JSSVGScriptElement.cpp.o
building of '/nix/store/wcszhj4v4wjv2isgl2q9agbrx6nw9dxm-webkitgtk-2.18.6.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/ac72z1qqpv4bkp593a2081vijf8avphg-sushi-3.24.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/ac72z1qqpv4bkp593a2081vijf8avphg-sushi-3.24.0.drv' failed
```
