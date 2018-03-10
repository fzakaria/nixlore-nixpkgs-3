From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome3.gnome-color-manager: init at 3.26.0
Date: Sat, 10 Mar 2018 05:54:35 +0000
Message-ID: <36728.c372005657@nixpkgs.nixlore.dev>
In-Reply-To: <36728@nixpkgs.nixlore.dev>
References: <36728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36728#issuecomment-372005657
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36728&attempt_id=12b5393e-4cf7-46b5-b376-facb4e30889d)

Partial log (click to expand)
```
[ 36%] Building CXX object Source/WebCore/CMakeFiles/WebCoreDerivedSources.dir/__/__/DerivedSources/WebCore/JSSVGFEMergeNodeElement.cpp.o
[ 36%] Building CXX object Source/WebCore/CMakeFiles/WebCoreDerivedSources.dir/__/__/DerivedSources/WebCore/JSSVGFEMorphologyElement.cpp.o
[ 36%] Building CXX object Source/WebCore/CMakeFiles/WebCoreDerivedSources.dir/__/__/DerivedSources/WebCore/JSSVGFEOffsetElement.cpp.o
[ 36%] Building CXX object Source/WebCore/CMakeFiles/WebCoreDerivedSources.dir/__/__/DerivedSources/WebCore/JSSVGFEPointLightElement.cpp.o
[ 36%] Building CXX object Source/WebCore/CMakeFiles/WebCoreDerivedSources.dir/__/__/DerivedSources/WebCore/JSSVGFESpecularLightingElement.cpp.o
[ 36%] Building CXX object Source/WebCore/CMakeFiles/WebCoreDerivedSources.dir/__/__/DerivedSources/WebCore/JSSVGFETurbulenceElement.cpp.o
building of '/nix/store/d3nh4q4j1yw1nhrvikd143gxyfflwkzk-webkitgtk-2.18.6.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/b89lc4jzcqqkj6v7byhfgkg6zfvij23v-gnome-online-accounts-3.26.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3zb540rf7n5580c4czr6fhrcf38b9zg0-gnome-control-center-3.26.2.drv': 5 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/3zb540rf7n5580c4czr6fhrcf38b9zg0-gnome-control-center-3.26.2.drv', '/nix/store/6dxdvbscqndyx7db6liphvgcygvdinf3-gnome-color-manager-3.26.0.drv' failed
```
