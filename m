From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 7.2.11 -> 7.2.12
Date: Fri, 09 Nov 2018 12:22:02 +0000
Message-ID: <50014.c437344205@nixpkgs.nixlore.dev>
In-Reply-To: <50014@nixpkgs.nixlore.dev>
References: <50014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50014#issuecomment-437344205
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50014&attempt_id=ba20034a-f1f1-4311-8946-139f030eb7d1)

Attempted: php

Partial log (click to expand)
```
/nix/store/95f1rp8wjn3wq5zrx02lrcfmrgrajcyr-php-7.2.12/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/95f1rp8wjn3wq5zrx02lrcfmrgrajcyr-php-7.2.12/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/95f1rp8wjn3wq5zrx02lrcfmrgrajcyr-php-7.2.12/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/95f1rp8wjn3wq5zrx02lrcfmrgrajcyr-php-7.2.12...
moving /nix/store/95f1rp8wjn3wq5zrx02lrcfmrgrajcyr-php-7.2.12/sbin/* to /nix/store/95f1rp8wjn3wq5zrx02lrcfmrgrajcyr-php-7.2.12/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/ybi7c6lpgqnflmsag9drskfd52hff19r-php-7.2.12-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ybi7c6lpgqnflmsag9drskfd52hff19r-php-7.2.12-dev
checking for references to /build in /nix/store/ybi7c6lpgqnflmsag9drskfd52hff19r-php-7.2.12-dev...
/nix/store/95f1rp8wjn3wq5zrx02lrcfmrgrajcyr-php-7.2.12
```
