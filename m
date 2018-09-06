From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-qt: 0.2.9 -> 0.2.10
Date: Thu, 06 Sep 2018 23:58:03 +0000
Message-ID: <46234.c419278208@nixpkgs.nixlore.dev>
In-Reply-To: <46234@nixpkgs.nixlore.dev>
References: <46234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46234#issuecomment-419278208
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46234&attempt_id=5a58c6e8-d985-4d73-99dd-db9d31a2e68b)

Attempted: neovim-qt

Partial log (click to expand)
```
        [C]: in function 'match'
        /build/source/src/nvim/generators/gen_declarations.lua:255: in main chunk
        [C]: at 0x00405660
make[2]: *** [src/nvim/CMakeFiles/nvim.dir/build.make:235: src/nvim/auto/eval.c.generated.h] Error 1
make[1]: *** [CMakeFiles/Makefile2:2865: src/nvim/CMakeFiles/nvim.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/xj1vycgldvbdcpx4mqr3br0mpcrwz7y0-neovim-unwrapped-0.3.1.drv' failed with exit code 2
cannot build derivation '/nix/store/bnjvpbw6c8ziy0s14n2fxhmjlln680hk-neovim-0.3.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wi16wdvv4mdphpw1gv4ry20zik2pg6xs-neovim-qt-0.2.10.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wi16wdvv4mdphpw1gv4ry20zik2pg6xs-neovim-qt-0.2.10.drv' failed
```
