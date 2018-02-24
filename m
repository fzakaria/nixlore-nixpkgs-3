From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nautilus: fixed mime types
Date: Sat, 24 Feb 2018 12:31:49 +0000
Message-ID: <35458.c368225350@nixpkgs.nixlore.dev>
In-Reply-To: <35458@nixpkgs.nixlore.dev>
References: <35458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35458#issuecomment-368225350
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35458&attempt_id=4caa1416-13ed-469e-8f27-6fcc91c7286b)

Partial log (click to expand)
```
[ 34%] Building CXX object Source/WebCore/CMakeFiles/WebCoreDerivedSources.dir/__/__/DerivedSources/WebCore/JSCommandLineAPIHost.cpp.o
[ 34%] Building CXX object Source/WebCore/CMakeFiles/WebCoreDerivedSources.dir/__/__/DerivedSources/WebCore/JSBarProp.cpp.o
[ 34%] Building CXX object Source/WebCore/CMakeFiles/WebCoreDerivedSources.dir/__/__/DerivedSources/WebCore/JSWebGPUTextureDescriptor.cpp.o
building of '/nix/store/w97rh4yqvkcljgzl705bhhl1v55pq9jd-webkitgtk-2.18.6.drv' timed out after 3200 seconds
cannot build derivation '/nix/store/5mdxil58py8mfwjgcymmgl2qwny25sy9-gnome-online-accounts-3.26.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hvxkf6yf38wl8bzmwhi1r9lhn89bv9c7-libgdata-0.17.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/22rwi0cr43698744cr519sw8a31z75h1-evolution-data-server-3.26.3.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/g6fhcnp935xhivk4k6cl7m65wq29xkcs-tracker-miners-2.0.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w7l7l2s44qg05ijk8sl6dz37hvmbanhj-nautilus-3.26.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/w7l7l2s44qg05ijk8sl6dz37hvmbanhj-nautilus-3.26.2.drv' failed
```
