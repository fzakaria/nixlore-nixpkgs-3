From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: remove confusing neovim parameter
Date: Sat, 10 Feb 2018 13:03:44 +0000
Message-ID: <34248.c364650996@nixpkgs.nixlore.dev>
In-Reply-To: <34248@nixpkgs.nixlore.dev>
References: <34248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34248#issuecomment-364650996
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34248&attempt_id=6ff3f090-2e94-43f6-84b2-96ae1cb41ce4)

Partial log (click to expand)
```
	/build/source/src/nvim/generators/gen_declarations.lua:232: in main chunk
	[C]: at 0x004052e0
make[2]: *** [src/nvim/CMakeFiles/nvim.dir/build.make:217: src/nvim/auto/eval.c.generated.h] Error 1
make[1]: *** [CMakeFiles/Makefile2:2451: src/nvim/CMakeFiles/nvim.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[  0%] Built target tty-test
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/myy4p9na3hkwsvi66qgwm02zv1hyxsbc-neovim-unwrapped-0.2.2.drv' failed with exit code 2
cannot build derivation '/nix/store/zj45llvn9nvffd0h1jzpjqcxgvnzjxkj-neovim.drv': 1 dependencies couldn't be built
error: build of '/nix/store/zj45llvn9nvffd0h1jzpjqcxgvnzjxkj-neovim.drv' failed
```
