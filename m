From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php71: 7.1.18 -> 7.1.19
Date: Mon, 25 Jun 2018 10:57:27 +0000
Message-ID: <42558.c399912829@nixpkgs.nixlore.dev>
In-Reply-To: <42558@nixpkgs.nixlore.dev>
References: <42558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42558#issuecomment-399912829
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42558&attempt_id=6f070d52-a2f9-447f-adce-22538308d9f6)

Attempted: php71

Partial log (click to expand)
```
/nix/store/dibpmhswvpkna8lcsm1vm8qx1qgx8xj7-php-7.1.19/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/dibpmhswvpkna8lcsm1vm8qx1qgx8xj7-php-7.1.19/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/dibpmhswvpkna8lcsm1vm8qx1qgx8xj7-php-7.1.19/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/dibpmhswvpkna8lcsm1vm8qx1qgx8xj7-php-7.1.19...
moving /nix/store/dibpmhswvpkna8lcsm1vm8qx1qgx8xj7-php-7.1.19/sbin/* to /nix/store/dibpmhswvpkna8lcsm1vm8qx1qgx8xj7-php-7.1.19/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/wbyyhvdg5s16sal3y5mx6b5ny4kgsnsw-php-7.1.19-dev
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/wbyyhvdg5s16sal3y5mx6b5ny4kgsnsw-php-7.1.19-dev
checking for references to /build in /nix/store/wbyyhvdg5s16sal3y5mx6b5ny4kgsnsw-php-7.1.19-dev...
/nix/store/dibpmhswvpkna8lcsm1vm8qx1qgx8xj7-php-7.1.19
```
