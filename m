From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.imagick: 3.4.3RC1 -> 3.4.3
Date: Sun, 24 Jun 2018 19:47:53 +0000
Message-ID: <42384.c399782501@nixpkgs.nixlore.dev>
In-Reply-To: <42384@nixpkgs.nixlore.dev>
References: <42384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42384#issuecomment-399782501
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42384&attempt_id=434ea09a-faf3-48b6-ac59-ba660086bc31)

Attempted: php70Packages.imagick, php71Packages.imagick, php72Packages.imagick, php56Packages.imagick

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/186f29a2d7kwj9c5x2l70kx2vhhjvgps-php-imagick-3.4.3
shrinking /nix/store/186f29a2d7kwj9c5x2l70kx2vhhjvgps-php-imagick-3.4.3/lib/php/extensions/imagick.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/186f29a2d7kwj9c5x2l70kx2vhhjvgps-php-imagick-3.4.3/lib
patching script interpreter paths in /nix/store/186f29a2d7kwj9c5x2l70kx2vhhjvgps-php-imagick-3.4.3
checking for references to /build in /nix/store/186f29a2d7kwj9c5x2l70kx2vhhjvgps-php-imagick-3.4.3...
/nix/store/186f29a2d7kwj9c5x2l70kx2vhhjvgps-php-imagick-3.4.3
/nix/store/jxy3qk3amx3ir87bgsqadg81z6cyhwxa-php-imagick-3.4.3
/nix/store/6s3z54p2w888s6vcinbf5v8hdi1mzw2m-php-imagick-3.4.3
/nix/store/90mwpkyh6ypbmc0pqkx0w7zv6ckj7s6v-php-imagick-3.4.3
```
