From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php72Packages.apcu_bc: init at 1.0.4
Date: Wed, 07 Nov 2018 08:07:43 +0000
Message-ID: <49791.c436538431@nixpkgs.nixlore.dev>
In-Reply-To: <49791@nixpkgs.nixlore.dev>
References: <49791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49791#issuecomment-436538431
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49791&attempt_id=27bf0edf-e242-4c70-8c46-6dcaac6bc66c)

Attempted: php71Packages.apcu, php71Packages.apcu_bc, php72Packages.apcu, php72Packages.apcu_bc

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/y5fdqkfshlqbsm0ywbgcq9n2dwyrvy7j-php-apcu_bc-1.0.4
shrinking /nix/store/y5fdqkfshlqbsm0ywbgcq9n2dwyrvy7j-php-apcu_bc-1.0.4/lib/php/extensions/apc.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y5fdqkfshlqbsm0ywbgcq9n2dwyrvy7j-php-apcu_bc-1.0.4/lib
patching script interpreter paths in /nix/store/y5fdqkfshlqbsm0ywbgcq9n2dwyrvy7j-php-apcu_bc-1.0.4
checking for references to /build in /nix/store/y5fdqkfshlqbsm0ywbgcq9n2dwyrvy7j-php-apcu_bc-1.0.4...
/nix/store/62phj4iwihl0chfi11mj7ydwj0d5453y-php-apcu-5.1.11
/nix/store/y5fdqkfshlqbsm0ywbgcq9n2dwyrvy7j-php-apcu_bc-1.0.4
/nix/store/c57f3gln4l7l6kv4j4frxygy6ykmfw1l-php-apcu-5.1.11
/nix/store/lhrpwq8h3q403mh2iz2dcqq5kingdngs-php-apcu_bc-1.0.4
```
