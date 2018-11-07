From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php72Packages.apcu_bc: init at 1.0.4
Date: Wed, 07 Nov 2018 08:04:16 +0000
Message-ID: <49791.c436537622@nixpkgs.nixlore.dev>
In-Reply-To: <49791@nixpkgs.nixlore.dev>
References: <49791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49791#issuecomment-436537622
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49791&attempt_id=fe382f86-998c-42e3-86ec-0b0641c2b2dd)

Attempted: php71Packages.apcu, php71Packages.apcu_bc, php72Packages.apcu, php72Packages.apcu_bc

Partial log (click to expand)
```
Don't forget to run 'make test'.

installing
install flags: SHELL=/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash EXTENSION_DIR=\$\(out\)/lib/php/extensions install
Installing shared extensions:     /nix/store/0sg7j07n6d4hskcq7r7m304nia3pmxi7-php-apcu_bc-1.0.4/lib/php/extensions/
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0sg7j07n6d4hskcq7r7m304nia3pmxi7-php-apcu_bc-1.0.4/lib
patching script interpreter paths in /nix/store/0sg7j07n6d4hskcq7r7m304nia3pmxi7-php-apcu_bc-1.0.4
error: build of '/nix/store/22hcq38xknb6w93ama7hqgc3g4388w8y-php-apcu_bc-1.0.4.drv', '/nix/store/q3ma0r4damn1kxkfr5ysvdxmblx349xa-php-apcu-5.1.11.drv' failed
```
