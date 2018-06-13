From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.2.2 -> 0.3.0
Date: Wed, 13 Jun 2018 17:18:44 +0000
Message-ID: <41922.c397017297@nixpkgs.nixlore.dev>
In-Reply-To: <41922@nixpkgs.nixlore.dev>
References: <41922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41922#issuecomment-397017297
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41922&attempt_id=8a985845-6bc8-430e-9109-894fb477b7c6)

Attempted: neovim

Partial log (click to expand)
```
stack traceback:
        [C]: in function 'match'
        /build/source/src/nvim/generators/gen_declarations.lua:255: in main chunk
        [C]: at 0x00405660
make[2]: *** [src/nvim/CMakeFiles/nvim.dir/build.make:235: src/nvim/auto/eval.c.generated.h] Error 1
make[1]: *** [CMakeFiles/Makefile2:2865: src/nvim/CMakeFiles/nvim.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/g76lcg5l56fza9jc4zdb46s088qq45a8-neovim-unwrapped-0.3.0.drv' failed with exit code 2
cannot build derivation '/nix/store/ix69iyynf6iis6kbmpnvx550plfjb0n0-neovim-0.3.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ix69iyynf6iis6kbmpnvx550plfjb0n0-neovim-0.3.0.drv' failed
```
