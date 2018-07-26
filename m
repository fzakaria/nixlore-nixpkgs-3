From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Enable mysqlnd as default
Date: Thu, 26 Jul 2018 11:42:14 +0000
Message-ID: <44117.c408069228@nixpkgs.nixlore.dev>
In-Reply-To: <44117@nixpkgs.nixlore.dev>
References: <44117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44117#issuecomment-408069228
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44117&attempt_id=a6b84bbe-70eb-4148-958a-55a16d504ba9)

Attempted: php

Partial log (click to expand)
```
/nix/store/mq49nzix08asryi8d005i4g1v633f0ii-php-7.2.7/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/n86k15k75jfjqx7k4lzprj055pm7ssjn-bash-4.4-p23/bin/sh"
/nix/store/mq49nzix08asryi8d005i4g1v633f0ii-php-7.2.7/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/n86k15k75jfjqx7k4lzprj055pm7ssjn-bash-4.4-p23/bin/sh"
/nix/store/mq49nzix08asryi8d005i4g1v633f0ii-php-7.2.7/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/n86k15k75jfjqx7k4lzprj055pm7ssjn-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/mq49nzix08asryi8d005i4g1v633f0ii-php-7.2.7...
moving /nix/store/mq49nzix08asryi8d005i4g1v633f0ii-php-7.2.7/sbin/* to /nix/store/mq49nzix08asryi8d005i4g1v633f0ii-php-7.2.7/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/qfz3prgw0zskcfjs55mk6wdpa31j92f7-php-7.2.7-dev
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qfz3prgw0zskcfjs55mk6wdpa31j92f7-php-7.2.7-dev
checking for references to /build in /nix/store/qfz3prgw0zskcfjs55mk6wdpa31j92f7-php-7.2.7-dev...
/nix/store/mq49nzix08asryi8d005i4g1v633f0ii-php-7.2.7
```
