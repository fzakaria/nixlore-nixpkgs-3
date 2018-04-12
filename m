From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: move FDK codec to optional choice
Date: Thu, 12 Apr 2018 01:44:41 +0000
Message-ID: <38809.c380648099@nixpkgs.nixlore.dev>
In-Reply-To: <38809@nixpkgs.nixlore.dev>
References: <38809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38809#issuecomment-380648099
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38809&attempt_id=9494874d-2397-4caa-875f-60a654d04004)

Attempted: handbrake

Partial log (click to expand)
```
   Compiling tempdir v0.3.5
   Compiling filetime v0.1.15
   Compiling build_helper v0.1.0 (file:///build/rustc-1.25.0-src/src/build_helper)
   Compiling rustc_binaryen v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_binaryen)
building of '/nix/store/0p4h4m63ki245n14vpk2xihn23lq1a4a-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/apcj2slll2axzpsnpyw7qxq0mymqdhly-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qi8m0z84cdhfspfx4chzl5ffamky2pm6-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5ysb8xkdvpvzm4x0czkj4dlfzjzzyj09-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0f1m8mf44sjhpzys57flhw97ifr238p0-handbrake-1.0.7.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/0f1m8mf44sjhpzys57flhw97ifr238p0-handbrake-1.0.7.drv' failed
```
