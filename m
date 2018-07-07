From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: shorten launch time marginally if an instance is already running
Date: Sat, 07 Jul 2018 13:39:36 +0000
Message-ID: <42839.c403216351@nixpkgs.nixlore.dev>
In-Reply-To: <42839@nixpkgs.nixlore.dev>
References: <42839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42839#issuecomment-403216351
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42839&attempt_id=53313311-929b-438f-80d8-bffde517e80c)

Attempted: qutebrowser

Partial log (click to expand)
```
[ 25%] Building CXX object Source/JavaScriptCore/CMakeFiles/JavaScriptCore.dir/__/__/DerivedSources/JavaScriptCore/inspector/InspectorBackendDispatchers.cpp.o
[ 25%] Building CXX object Source/JavaScriptCore/CMakeFiles/JavaScriptCore.dir/yarr/YarrPattern.cpp.o
[ 25%] Building CXX object Source/JavaScriptCore/CMakeFiles/JavaScriptCore.dir/__/__/DerivedSources/JavaScriptCore/JSCBuiltins.cpp.o
[ 25%] Building CXX object Source/JavaScriptCore/CMakeFiles/JavaScriptCore.dir/API/JSStringRefQt.cpp.o
[ 25%] Building CXX object Source/JavaScriptCore/CMakeFiles/JavaScriptCore.dir/yarr/YarrJIT.cpp.o
[ 25%] Building CXX object Source/JavaScriptCore/CMakeFiles/JavaScriptCore.dir/yarr/YarrInterpreter.cpp.o
building of '/nix/store/93fzirkkdm3s4wjhx8930ichg76fhsp3-qtwebkit-5.212-alpha-01-26-2018.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/9zbi6ghmz0lccb4gv6f5v75rvs68s12j-python3.6-PyQt-5.10.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/dnph7rkrwv87fkmki9j5fvsylar2jpz4-qutebrowser-1.4.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/dnph7rkrwv87fkmki9j5fvsylar2jpz4-qutebrowser-1.4.0.drv' failed
```
