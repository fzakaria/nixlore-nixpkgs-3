From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add setup-hooks for scons and waf
Date: Wed, 14 Nov 2018 02:14:48 +0000
Message-ID: <50293.c438512212@nixpkgs.nixlore.dev>
In-Reply-To: <50293@nixpkgs.nixlore.dev>
References: <50293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50293#issuecomment-438512212
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50293&attempt_id=4ac2141c-4b94-4e60-8964-38263553f3a2)

Attempted: btanks, gpsd, mongodb, scons, swift-im, swiften, wafHook, wxmupen64plus

Partial log (click to expand)
```
Skipping ranlib for build/nixos/mongo/db/librange_deleter.a
g++ -o build/nixos/mongo/db/run_commands.o -c -Woverloaded-virtual -Wno-maybe-uninitialized -std=c++11 -fno-omit-frame-pointer -fno-strict-aliasing -ggdb -pthread -Wall -Wsign-compare -Wno-unknown-pragmas -Winvalid-pch -O2 -Wno-unused-local-typedefs -Wno-unused-function -Wno-deprecated-declarations -Wno-unused-const-variable -Wno-unused-but-set-variable -Wno-missing-braces -fstack-protector-strong -fno-builtin-memcmp -fPIE -DNDEBUG -D_FORTIFY_SOURCE=2 -DBOOST_THREAD_VERSION=4 -DBOOST_THREAD_DONT_PROVIDE_VARIADIC_THREAD -DBOOST_SYSTEM_NO_DEPRECATED -DBOOST_OPTIONAL_USE_SINGLETON_DEFINITION_OF_NONE -Isrc/third_party/asio-asio-1-11-0/asio/include -Isrc/third_party/s2 -Ibuild/nixos -Isrc src/mongo/db/run_commands.cpp
building of '/nix/store/9rxrg3c7wz5p69dnf92n7lh7gf90f1yc-mongodb-3.4.10.drv' timed out after 3600 seconds
  CXX Swiften/Network/NATTraverser.o
  CXX Swiften/Network/NullNATTraverser.o
  CXX Swiften/Network/NATTraversalGetPublicIPRequest.o
  CXX Swiften/Network/NATTraversalForwardPortRequest.o
  CXX Swiften/Network/NATTraversalRemovePortForwardingRequest.o
building of '/nix/store/62sfxw2gg0b8s8i1zfjzbp5a46d1vxm0-swift-im-4.0.2.drv' timed out after 3600 seconds
error: build of '/nix/store/62sfxw2gg0b8s8i1zfjzbp5a46d1vxm0-swift-im-4.0.2.drv', '/nix/store/9rxrg3c7wz5p69dnf92n7lh7gf90f1yc-mongodb-3.4.10.drv', '/nix/store/jxlc3qplb0589df1skxz9g64cfkx0hbd-gpsd-3.16.drv', '/nix/store/rgljy92dnvv41i7bk4n96i5cmvvqn000-swiften-4.0.2.drv' failed
```
