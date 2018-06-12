From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: 0.2.2 -> 0.3.0
Date: Tue, 12 Jun 2018 08:30:37 +0000
Message-ID: <41873.c396509793@nixpkgs.nixlore.dev>
In-Reply-To: <41873@nixpkgs.nixlore.dev>
References: <41873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41873#issuecomment-396509793
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41873&attempt_id=3bbb3517-6364-4bcc-ba28-65af8581d34b)

Attempted: neovim

Partial log (click to expand)
```
        /build/source/src/nvim/generators/gen_declarations.lua:255: in main chunk
        [C]: at 0x00405660
make[2]: *** [src/nvim/CMakeFiles/nvim.dir/build.make:253: src/nvim/auto/eval/encode.c.generated.h] Error 1
make[1]: *** [CMakeFiles/Makefile2:2865: src/nvim/CMakeFiles/nvim.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[100%] Built target tty-test
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/g76lcg5l56fza9jc4zdb46s088qq45a8-neovim-unwrapped-0.3.0.drv' failed with exit code 2
cannot build derivation '/nix/store/94kj7nh1cd1ksrsqxjr5d7zybiwa4rb3-neovim-0.3.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/94kj7nh1cd1ksrsqxjr5d7zybiwa4rb3-neovim-0.3.0.drv' failed
```
