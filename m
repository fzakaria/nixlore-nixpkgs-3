From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updating dependencies of neovim
Date: Mon, 07 May 2018 04:23:01 +0000
Message-ID: <39696.c386953817@nixpkgs.nixlore.dev>
In-Reply-To: <39696@nixpkgs.nixlore.dev>
References: <39696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39696#issuecomment-386953817
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39696&attempt_id=286625bd-60a4-4314-9d2b-864a6637f784)

Attempted: neovim

Partial log (click to expand)
```
        /build/source/src/nvim/generators/gen_declarations.lua:232: in main chunk
        [C]: at 0x004057f0
make[2]: *** [src/nvim/CMakeFiles/nvim.dir/build.make:235: src/nvim/auto/eval/encode.c.generated.h] Error 1
make[1]: *** [CMakeFiles/Makefile2:2761: src/nvim/CMakeFiles/nvim.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 50%] Built target tty-test
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/9xqpchd9ic6sf1qig29v3li63klyk21j-neovim-unwrapped-0.2.2.drv' failed with exit code 2
cannot build derivation '/nix/store/iq40bpq63zrgspjkdl6sgf1ns2zagbhx-neovim.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/iq40bpq63zrgspjkdl6sgf1ns2zagbhx-neovim.drv' failed
```
