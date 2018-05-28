From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix derivation names
Date: Mon, 28 May 2018 04:28:27 +0000
Message-ID: <41162.c392415911@nixpkgs.nixlore.dev>
In-Reply-To: <41162@nixpkgs.nixlore.dev>
References: <41162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41162#issuecomment-392415911
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41162&attempt_id=3fa8d952-826b-4743-ab11-19142b315003)

Attempted: altcoins.mist, infamousPlugins, manuskript, neovim-remote

The following builds were skipped because they don't evaluate on x86_64-linux: swh-lv2

Partial log (click to expand)
```
[9334/17795] CXX obj/v8/v8_builtins_generators/keyed-store-generic.o
[9335/17795] CXX obj/v8/v8_builtins_generators/setup-interpreter-internal.o
[9336/17795] CXX obj/v8/v8_builtins_generators/interpreter-intrinsics-generator.o
[9337/17795] STAMP obj/v8/v8_builtins_setup.inputdeps.stamp
[9338/17795] CXX obj/v8/v8_builtins_generators/interpreter-assembler.o
[9339/17795] CXX obj/v8/v8_builtins_generators/interpreter-generator.o
building of '/nix/store/ydniya358jhjz76fzh6wbamsa0gqvpkh-qtwebengine-5.10.1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/qca1rqcbjpjxyyii62f6c0p2jksl8d9x-python3.6-PyQt-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/02bi1fjik8aqwzx0adgaavkdcy1c57hk-manuskript-0.3.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/02bi1fjik8aqwzx0adgaavkdcy1c57hk-manuskript-0.3.0.drv' failed
```
