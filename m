From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5-threadsafe: 1.10.3 -> 1.10.4
Date: Mon, 19 Nov 2018 17:46:54 +0000
Message-ID: <50738.c439981427@nixpkgs.nixlore.dev>
In-Reply-To: <50738@nixpkgs.nixlore.dev>
References: <50738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50738#issuecomment-439981427
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50738&attempt_id=2e50b332-6a9e-4715-9abb-c4a7c95f9b21)

Attempted: hdf5-threadsafe

Partial log (click to expand)
```
cannot build derivation '/nix/store/9wz7d7nxi2yhvi5dhq0nzgwlsc0c14vn-clang-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/372n5gnp6088yk92cikmdnsrqh6gb1zq-compiler-rt-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pna9s3cspkkx7qfbwl09dblwjgwn08hq-cctools-binutils-darwin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5rzbmkg7za1rqbcv7blhjj0gqjwklcdh-cctools-binutils-darwin-wrapper.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w2j5zljrlpj07cgc4hq5xw0kl97b9hp4-clang-wrapper-5.0.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/0fyjbzdcda241j1ibh68gv5f25rslyrb-stdenv-darwin.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/10i596kkwacnza4fh2vqc5r0gmzx18wj-remove-references-to.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9y8c66lbibw5hic2bnc7pzpgkvc5pwwk-stdenv-darwin.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/kaac8jhadwb48mr3czj479vbk2yv59mi-hdf5-1.10.4.drv': 3 dependencies couldn't be built
error: build of '/nix/store/kaac8jhadwb48mr3czj479vbk2yv59mi-hdf5-1.10.4.drv' failed
```
