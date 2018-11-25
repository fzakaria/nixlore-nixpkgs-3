From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Fix CVE-2018-17082 (nixos-unstable)
Date: Sun, 25 Nov 2018 14:10:30 +0000
Message-ID: <50511.c441443322@nixpkgs.nixlore.dev>
In-Reply-To: <50511@nixpkgs.nixlore.dev>
References: <50511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50511#issuecomment-441443322
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50511&attempt_id=2741c29e-e06c-4d4c-8eaa-3b5d4703b7f5)

Attempted: php

Partial log (click to expand)
```
/nix/store/hpw3ysi8khgffm75y3v64xyml53avjw7-php-7.2.12/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/sh"
/nix/store/hpw3ysi8khgffm75y3v64xyml53avjw7-php-7.2.12/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/sh"
/nix/store/hpw3ysi8khgffm75y3v64xyml53avjw7-php-7.2.12/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/hpw3ysi8khgffm75y3v64xyml53avjw7-php-7.2.12...
moving /nix/store/hpw3ysi8khgffm75y3v64xyml53avjw7-php-7.2.12/sbin/* to /nix/store/hpw3ysi8khgffm75y3v64xyml53avjw7-php-7.2.12/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/cyi8mnwl5d52nan88dp350lkhg41sfi6-php-7.2.12-dev
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/cyi8mnwl5d52nan88dp350lkhg41sfi6-php-7.2.12-dev
checking for references to /build in /nix/store/cyi8mnwl5d52nan88dp350lkhg41sfi6-php-7.2.12-dev...
/nix/store/hpw3ysi8khgffm75y3v64xyml53avjw7-php-7.2.12
```
