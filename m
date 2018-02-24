From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nautilus: fixed mime types
Date: Sat, 24 Feb 2018 12:37:43 +0000
Message-ID: <35458.c368225685@nixpkgs.nixlore.dev>
In-Reply-To: <35458@nixpkgs.nixlore.dev>
References: <35458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35458#issuecomment-368225685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35458&attempt_id=cbdd0197-5062-4ac0-9cf4-01611b1a01af)

Partial log (click to expand)
```
[ 18%] Building CXX object Source/JavaScriptCore/CMakeFiles/JavaScriptCore.dir/runtime/ScriptExecutable.cpp.o
[ 18%] Building CXX object Source/JavaScriptCore/CMakeFiles/JavaScriptCore.dir/runtime/SetConstructor.cpp.o
[ 18%] Building CXX object Source/JavaScriptCore/CMakeFiles/JavaScriptCore.dir/runtime/SetIteratorPrototype.cpp.o
building of ‘/nix/store/dyl81wpgjsr8wr59pn1nri87kx05waby-webkitgtk-2.18.6.drv’ timed out after 3600 seconds
cannot build derivation ‘/nix/store/s0abp6ipn5vq3c0ip304771aw3if590v-gnome-online-accounts-3.26.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/y83h33z0y24ah3r4ayl3vi83ph4207fp-libgdata-0.17.9.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/sjq5gbcnx7wqig9g4j98wrzvpz794q65-evolution-data-server-3.26.3.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/n1zv8b5318s1nn3jb60r4m8xn2qll7qn-tracker-miners-2.0.3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/sj9prhv14fd95rc891mb48lmi60m21aw-nautilus-3.26.2.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/sj9prhv14fd95rc891mb48lmi60m21aw-nautilus-3.26.2.drv’ failed
```
