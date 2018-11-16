From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php72Packages.apcu_bc: init at 1.0.4
Date: Fri, 16 Nov 2018 15:03:36 +0000
Message-ID: <49791.c439420597@nixpkgs.nixlore.dev>
In-Reply-To: <49791@nixpkgs.nixlore.dev>
References: <49791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49791#issuecomment-439420597
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49791&attempt_id=d97572f4-b421-4f8f-9fef-238d69c3d6ce)

Attempted: php72Packages.apcu_bc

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
/nix/store/0sg7j07n6d4hskcq7r7m304nia3pmxi7-php-apcu_bc-1.0.4
```
