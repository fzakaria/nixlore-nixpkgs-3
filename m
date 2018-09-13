From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leo-editor: 5.6 -> 5.7.3, fix build
Date: Thu, 13 Sep 2018 01:12:14 +0000
Message-ID: <46589.c420849241@nixpkgs.nixlore.dev>
In-Reply-To: <46589@nixpkgs.nixlore.dev>
References: <46589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46589#issuecomment-420849241
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46589&attempt_id=4b8d0bff-6abf-4bce-abbb-c15d28a24d98)

Attempted: leo-editor

Partial log (click to expand)
```
[ 68%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/JSIDBTransaction.cpp.o
[ 68%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/JSIDBVersionChangeEvent.cpp.o
[ 68%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/JSWorkerGlobalScopeIndexedDatabase.cpp.o
[ 68%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/JSUIRequestEvent.cpp.o
[ 68%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/JSMediaControlsHost.cpp.o
[ 68%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/JSHTMLMediaElementMediaSession.cpp.o
building of '/nix/store/w2mi5hdppz7wn93gc066x6ddclfpdwxa-qtwebkit-5.212-alpha-01-26-2018.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/s4v9hgwl1q8hggrpyajlkphdnk3b990z-python3.6-PyQt-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kvili59wgk7ryshx2iv6zlgpn9fws3db-leo-editor-5.7.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/kvili59wgk7ryshx2iv6zlgpn9fws3db-leo-editor-5.7.3.drv' failed
```
