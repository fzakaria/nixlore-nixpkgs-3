From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnused: 4.4 -> 4.5
Date: Mon, 02 Apr 2018 14:58:29 +0000
Message-ID: <38332.c377948353@nixpkgs.nixlore.dev>
In-Reply-To: <38332@nixpkgs.nixlore.dev>
References: <38332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38332#issuecomment-377948353
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38332&attempt_id=9fb7f5be-6529-43bb-b4e3-e64560ffa96e)

Attempted: gnused

Partial log (click to expand)
```
cannot build derivation '/nix/store/wj9lxg0y579x6xdmygggmy1mbj2nrdxg-adv_cmds-osx-10.5.8.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/h09jyga6c7y7w82ylzf8gskzcjq63zji-cctools-port-895.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/x560c2kp2jzaqhj8wmh4v2z84f11frzk-cctools-binutils-darwin.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ds0ri4x9a1lm93nbx80a599mc1ply6li-cctools-binutils-darwin-wrapper.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/8pwjddk26gv9r177ap7bhpjcscrh14mi-bash-4.4-p19.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/mizxbhqk91wjz2b1dr5z1bsk3an20kna-bootstrap-stage3-binutils-wrapper.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/1v9907x0srxpq73r3x446062gc3m955k-bootstrap-stage3-clang-wrapper.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/rzvs11x4jcclbm1ij6gi8anars8gz4lf-bootstrap-stage3-stdenv-darwin.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/chrsskwzi7q9mhjirvmp0bvlfs5a73mw-gnused-4.5.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/chrsskwzi7q9mhjirvmp0bvlfs5a73mw-gnused-4.5.drv' failed
```
