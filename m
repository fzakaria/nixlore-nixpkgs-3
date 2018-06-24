From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpPackages.apcu: {4.0.7,5.1.8} -> {4.0.7,5.1.11}
Date: Sun, 24 Jun 2018 20:04:33 +0000
Message-ID: <42385.c399783592@nixpkgs.nixlore.dev>
In-Reply-To: <42385@nixpkgs.nixlore.dev>
References: <42385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42385#issuecomment-399783592
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42385&attempt_id=d3288100-9bc2-4e23-afbc-c66f25c95a18)

Attempted: phpPackages.apcu, phpPackages.apcu51, php56Packages.apcu40

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8vic5rb0n7w72spnrgxnqx5yiq2bpldb-php-apcu-5.1.11
shrinking /nix/store/8vic5rb0n7w72spnrgxnqx5yiq2bpldb-php-apcu-5.1.11/lib/php/extensions/apcu.so
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8vic5rb0n7w72spnrgxnqx5yiq2bpldb-php-apcu-5.1.11/lib
patching script interpreter paths in /nix/store/8vic5rb0n7w72spnrgxnqx5yiq2bpldb-php-apcu-5.1.11
checking for references to /build in /nix/store/8vic5rb0n7w72spnrgxnqx5yiq2bpldb-php-apcu-5.1.11...
/nix/store/8vic5rb0n7w72spnrgxnqx5yiq2bpldb-php-apcu-5.1.11
/nix/store/8vic5rb0n7w72spnrgxnqx5yiq2bpldb-php-apcu-5.1.11
/nix/store/dvmrnh2i7h71yh393jqdphg2ilnw84n8-php-apcu-4.0.11
```
