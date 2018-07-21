From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: 0.3.0 -> 0.3.1
Date: Sat, 21 Jul 2018 21:32:34 +0000
Message-ID: <43925.c406824784@nixpkgs.nixlore.dev>
In-Reply-To: <43925@nixpkgs.nixlore.dev>
References: <43925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43925#issuecomment-406824784
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43925&attempt_id=605641a5-ab9b-44a8-8afb-316845be8c9b)

Attempted: neovim-unwrapped

Partial log (click to expand)
```
        [C]: in function 'match'
        /build/source/src/nvim/generators/gen_declarations.lua:255: in main chunk
        [C]: at 0x00405660
make[2]: *** [src/nvim/CMakeFiles/nvim.dir/build.make:253: src/nvim/auto/eval/encode.c.generated.h] Error 1
make[1]: *** [CMakeFiles/Makefile2:2865: src/nvim/CMakeFiles/nvim.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[  0%] Built target tty-test
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/s84cfy5r44kmqsxqr422h1n9zy02acyi-neovim-unwrapped-0.3.1.drv' failed with exit code 2
error: build of '/nix/store/s84cfy5r44kmqsxqr422h1n9zy02acyi-neovim-unwrapped-0.3.1.drv' failed
```
