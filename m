From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.2.1 -> 0.2.2
Date: Sun, 21 Jan 2018 19:40:23 +0000
Message-ID: <34113.r90342035@nixpkgs.nixlore.dev>
In-Reply-To: <34113@nixpkgs.nixlore.dev>
References: <34113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34113#pullrequestreview-90342035
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
stack traceback:
	[C]: in function 'match'
	/build/source/src/nvim/generators/gen_declarations.lua:232: in main chunk
	[C]: at 0x004052e0
make[2]: *** [src/nvim/CMakeFiles/nvim.dir/build.make:262: src/nvim/auto/eval/typval.c.generated.h] Error 1
make[1]: *** [CMakeFiles/Makefile2:2451: src/nvim/CMakeFiles/nvim.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/lc1zdvda476w594x6mab6arsvmbbynmv-neovim-unwrapped-0.2.2.drv' failed with exit code 2
cannot build derivation '/nix/store/05xskkqgxriyg2bp16yrh5ignl1dhvnr-neovim.drv': 1 dependencies couldn't be built
error: build of '/nix/store/05xskkqgxriyg2bp16yrh5ignl1dhvnr-neovim.drv' failed
```
