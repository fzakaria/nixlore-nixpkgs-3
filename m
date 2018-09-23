From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: make isELF more precise
Date: Sun, 23 Sep 2018 21:57:24 +0000
Message-ID: <47249.c423851032@nixpkgs.nixlore.dev>
In-Reply-To: <47249@nixpkgs.nixlore.dev>
References: <47249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47249#issuecomment-423851032
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47249&attempt_id=0eb5d6fc-2209-4fd5-ab44-ba08075c88d1)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/nf04aykq06dnd6crhsccrpj8vagaznh7-flex-2.6.4.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/dzp61f7ds3mpngnix717h6mlg5n8bga3-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/sq6gc110gy3a76p7yxmwzdz4zhd49jk7-bootstrap_cmds-dev-tools-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/srkrvawcx6q7r154zk8kqfyaf0pfjijz-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/vyh5gpsdgbq5g44pf8qzm15iz1gz28rd-clang-wrapper-5.0.2.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/s18v0ik66f42dbkcs253z11bn4hdyzh5-libkrb5-1.15.2.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/ai18hw31vj7mida7wv4bzb95h7irarcd-curl-7.61.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/a92ymmiksabzkay25mj4llzr8ykcfljy-swift-corefoundation.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/1k7a5li0wi7pvif0dibrsfcksvm9kryy-stdenv-darwin.drv': 42 dependencies couldn't be built
error: build of '/nix/store/1k7a5li0wi7pvif0dibrsfcksvm9kryy-stdenv-darwin.drv' failed
```
