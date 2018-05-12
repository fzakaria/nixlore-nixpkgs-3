From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libraw: 0.18.7 -> 0.18.11 [18.03]
Date: Sat, 12 May 2018 14:46:34 +0000
Message-ID: <40402.c388560037@nixpkgs.nixlore.dev>
In-Reply-To: <40402@nixpkgs.nixlore.dev>
References: <40402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40402#issuecomment-388560037
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40402&attempt_id=d8bc0dd7-a8ab-45c4-8940-8384710891b8)

Attempted: libraw, krita, shotwell, gthumb, nomacs

Partial log (click to expand)
```
[1458/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/Shared/SharedStringHashTableReadOnly.cpp.o
[1459/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/Shared/SharedStringHashTable.cpp.o
[1460/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/NetworkProcess/NetworkSession.cpp.o
[1461/2153] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/Platform/IPC/ArgumentCoders.cpp.o
building of '/nix/store/3hhn75x4kvkk4wl7lvn9fnynqynl01ax-webkitgtk-2.20.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wjs7aip8qbgnqvrfqpgsagqn7b8hf41i-gnome-online-accounts-3.26.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4dzmjf5g4d3wmp8s0xbps1i369429hw2-gthumb-3.6.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/g3nm37bcsi867mk084vs4nfk875b7dl5-libgdata-0.17.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/53j1q3pbxgdxgq08ya9fw0sk2skvr1v3-shotwell-0.27.4.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/4dzmjf5g4d3wmp8s0xbps1i369429hw2-gthumb-3.6.0.drv', '/nix/store/53j1q3pbxgdxgq08ya9fw0sk2skvr1v3-shotwell-0.27.4.drv', '/nix/store/k9yspzcijxjd6q43n2gsfr8k4szkcdip-krita-3.3.3.drv' failed
```
