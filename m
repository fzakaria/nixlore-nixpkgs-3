From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] neovim: fix gperf error on dev-version
Date: Sat, 12 May 2018 21:24:45 +0000
Message-ID: <40400.c388584020@nixpkgs.nixlore.dev>
In-Reply-To: <40400@nixpkgs.nixlore.dev>
References: <40400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40400#issuecomment-388584020
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40400&attempt_id=e845c97d-786e-4470-945a-bf8678da23db)

Attempted: neovim

Partial log (click to expand)
```
        [C]: in function 'match'
        /build/source/src/nvim/generators/gen_declarations.lua:232: in main chunk
        [C]: at 0x004057f0
[ 50%] Built target tty-test
make[2]: *** [src/nvim/CMakeFiles/nvim.dir/build.make:235: src/nvim/auto/eval/encode.c.generated.h] Error 1
make[1]: *** [CMakeFiles/Makefile2:2761: src/nvim/CMakeFiles/nvim.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/lij0p4lrzn5cyl5if3hqlg261m0bwnjr-neovim-unwrapped-0.2.2.drv' failed with exit code 2
cannot build derivation '/nix/store/5mkykr9q1y71gbchfcsc90z74m50dkvc-neovim.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/5mkykr9q1y71gbchfcsc90z74m50dkvc-neovim.drv' failed
```
