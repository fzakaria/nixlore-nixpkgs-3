From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add setup-hooks for scons and waf
Date: Wed, 14 Nov 2018 00:46:26 +0000
Message-ID: <50293.c438494899@nixpkgs.nixlore.dev>
In-Reply-To: <50293@nixpkgs.nixlore.dev>
References: <50293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50293#issuecomment-438494899
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50293&attempt_id=cb98157f-f8bb-415f-ac1f-158db2e5ac40)

Attempted: btanks, gpsd, mongodb, scons, swift-im, swiften, wafHook, wxmupen64plus

Partial log (click to expand)
```
Skipping ranlib for build/nixos/mongo/db/librange_arithmetic.a
g++ -o build/nixos/mongo/db/range_deleter.o -c -Woverloaded-virtual -Wno-maybe-uninitialized -std=c++11 -fno-omit-frame-pointer -fno-strict-aliasing -ggdb -pthread -Wall -Wsign-compare -Wno-unknown-pragmas -Winvalid-pch -O2 -Wno-unused-local-typedefs -Wno-unused-function -Wno-deprecated-declarations -Wno-unused-const-variable -Wno-unused-but-set-variable -Wno-missing-braces -fstack-protector-strong -fno-builtin-memcmp -fPIE -DNDEBUG -D_FORTIFY_SOURCE=2 -DBOOST_THREAD_VERSION=4 -DBOOST_THREAD_DONT_PROVIDE_VARIADIC_THREAD -DBOOST_SYSTEM_NO_DEPRECATED -DBOOST_OPTIONAL_USE_SINGLETON_DEFINITION_OF_NONE -Isrc/third_party/asio-asio-1-11-0/asio/include -Isrc/third_party/s2 -Ibuild/nixos -Isrc src/mongo/db/range_deleter.cpp
building of '/nix/store/y76iqbq6qd7j7rs6nigj4w5qj06qkmpy-mongodb-3.4.10.drv' timed out after 3600 seconds
  CXX Swiften/Network/ProxyProvider.o
  CXX Swiften/Network/NullProxyProvider.o
  CXX Swiften/Network/NATTraverser.o
  CXX Swiften/Network/NullNATTraverser.o
  CXX Swiften/Network/NATTraversalGetPublicIPRequest.o
building of '/nix/store/3m3d28j7qnmy22yzh8v6hhdxg0pb9h1b-swift-im-4.0.2.drv' timed out after 3600 seconds
error: build of '/nix/store/3m3d28j7qnmy22yzh8v6hhdxg0pb9h1b-swift-im-4.0.2.drv', '/nix/store/9c1mi89n3vq09wdsrzrmna5gsz1y98l3-swiften-4.0.2.drv', '/nix/store/y76iqbq6qd7j7rs6nigj4w5qj06qkmpy-mongodb-3.4.10.drv' failed
```
