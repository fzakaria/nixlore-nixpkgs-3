From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.2.3 -> 5.2.4
Date: Thu, 13 Sep 2018 19:48:57 +0000
Message-ID: <46617.c421130668@nixpkgs.nixlore.dev>
In-Reply-To: <46617@nixpkgs.nixlore.dev>
References: <46617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46617#issuecomment-421130668
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46617&attempt_id=f4e84569-cc96-453f-9683-1b4387cd7e96)

Attempted: grafana

Partial log (click to expand)
```
[ 70%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/JSScriptProcessorNode.cpp.o
[ 70%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/JSSQLTransactionCallback.cpp.o
[ 70%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/JSSQLTransactionErrorCallback.cpp.o
[ 70%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/JSCloseEvent.cpp.o
[ 70%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/JSWebSocket.cpp.o
[ 70%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/JSCryptoKey.cpp.o
building of '/nix/store/w2mi5hdppz7wn93gc066x6ddclfpdwxa-qtwebkit-5.212-alpha-01-26-2018.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/2pg7fy6xnklvpjkg28b3d3c41cdqj8x9-phantomjs-2.1.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1qhkzb6l7rk29pg9snk8q5x7c8cbcw9v-grafana-5.2.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1qhkzb6l7rk29pg9snk8q5x7c8cbcw9v-grafana-5.2.4.drv' failed
```
