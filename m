From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Support building putty for windows
Date: Tue, 07 Aug 2018 19:23:17 +0000
Message-ID: <44632.c411172287@nixpkgs.nixlore.dev>
In-Reply-To: <44632@nixpkgs.nixlore.dev>
References: <44632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44632#issuecomment-411172287
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44632&attempt_id=72ddb3eb-ac27-4729-a11b-2318069af7de)

Attempted: pkgsCross.mingw32.putty

Partial log (click to expand)
```
building of '/nix/store/qjdpgn7yb3yy0rl8izzicmm8y2zqbydy-i686-pc-mingw32-stage-static-gcc-debug-7.3.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/vpmkgy44adafd5j7s0143nfqwxgi798q-i686-pc-mingw32-stage-static-gcc-debug-wrapper-7.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3j1mvjwix68z2zwb9l48ijsz8qfzlhg5-stdenv-linux.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s0azwwikrzipdpv33bqj47hgld4m2jzr-mingw-w64-5.0.4-i686-pc-mingw32.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8hzswb136pmjxdwrlk1jx3x1hsczhagq-i686-pc-mingw32-binutils-wrapper-2.30.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vdyynaxdrwy8gpqgq423kjzz9sgr90mz-i686-pc-mingw32-stage-final-gcc-debug-7.3.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/h6x7q34br6rkw6w4ap0dzwmr6qngy36s-i686-pc-mingw32-stage-final-gcc-debug-wrapper-7.3.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/qrvrw7fkfkg7bdcvnz84vvj8qkrcf599-stdenv-linux.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r8sz8rhqj9jslj5aaxg4lvl40sk86i4s-putty-0.70-i686-pc-mingw32.drv': 1 dependencies couldn't be built
error: build of '/nix/store/r8sz8rhqj9jslj5aaxg4lvl40sk86i4s-putty-0.70-i686-pc-mingw32.drv' failed
```
