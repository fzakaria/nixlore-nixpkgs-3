From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim wrapper: build with nodejs support
Date: Wed, 07 Nov 2018 21:07:15 +0000
Message-ID: <49884.c436777543@nixpkgs.nixlore.dev>
In-Reply-To: <49884@nixpkgs.nixlore.dev>
References: <49884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49884#issuecomment-436777543
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49884&attempt_id=a1a706f8-180e-4fae-a466-41d3437bd20a)

Attempted: neovim

Partial log (click to expand)
```
stack traceback:
        [C]: in function 'match'
        /build/source/src/nvim/generators/gen_declarations.lua:255: in main chunk
        [C]: at 0x00405660
make[2]: *** [src/nvim/CMakeFiles/nvim.dir/build.make:253: src/nvim/auto/eval/encode.c.generated.h] Error 1
make[1]: *** [CMakeFiles/Makefile2:2870: src/nvim/CMakeFiles/nvim.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/03aa9ky5bkr7lhiy22yh4di18gjn8wwy-neovim-unwrapped-0.3.1.drv' failed with exit code 2
cannot build derivation '/nix/store/xlwz6czhyymxks1vyh4il8lsdzsjb1p3-neovim-0.3.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xlwz6czhyymxks1vyh4il8lsdzsjb1p3-neovim-0.3.1.drv' failed
```
