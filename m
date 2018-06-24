From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.imagick: 3.4.3RC1 -> 3.4.3
Date: Sun, 24 Jun 2018 20:00:12 +0000
Message-ID: <42384.c399783305@nixpkgs.nixlore.dev>
In-Reply-To: <42384@nixpkgs.nixlore.dev>
References: <42384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42384#issuecomment-399783305
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42384&attempt_id=cc63261f-9857-4440-b5ac-7be5dd361d9f)

Attempted: php70Packages.imagick, php71Packages.imagick, php72Packages.imagick, php56Packages.imagick

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/2nna1xl1a11irxawkwgpwkw44j0dl9r6-php-imagick-3.4.3
shrinking /nix/store/2nna1xl1a11irxawkwgpwkw44j0dl9r6-php-imagick-3.4.3/lib/php/extensions/imagick.so
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2nna1xl1a11irxawkwgpwkw44j0dl9r6-php-imagick-3.4.3/lib
patching script interpreter paths in /nix/store/2nna1xl1a11irxawkwgpwkw44j0dl9r6-php-imagick-3.4.3
checking for references to /build in /nix/store/2nna1xl1a11irxawkwgpwkw44j0dl9r6-php-imagick-3.4.3...
/nix/store/lz20jfqva6bzbdc0bql7w4b9qm6s7p3z-php-imagick-3.4.3
/nix/store/a5v57q579345h6bs4df4hfh4b09zpkwl-php-imagick-3.4.3
/nix/store/2nna1xl1a11irxawkwgpwkw44j0dl9r6-php-imagick-3.4.3
/nix/store/wl0ywwhl37h5hrn42imch19g4dprp70z-php-imagick-3.4.3
```
