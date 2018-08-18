From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php71: 7.1.20 -> 7.1.21 [stable backport]
Date: Sat, 18 Aug 2018 10:29:06 +0000
Message-ID: <45297.c414048315@nixpkgs.nixlore.dev>
In-Reply-To: <45297@nixpkgs.nixlore.dev>
References: <45297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45297#issuecomment-414048315
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45297&attempt_id=b4fc9bbb-faec-48fe-813d-346126938b10)

Attempted: php71

Partial log (click to expand)
```
/nix/store/kzml295iy66wzifhsmh0v2wladph1x2c-php-7.1.21/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
/nix/store/kzml295iy66wzifhsmh0v2wladph1x2c-php-7.1.21/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
/nix/store/kzml295iy66wzifhsmh0v2wladph1x2c-php-7.1.21/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/kzml295iy66wzifhsmh0v2wladph1x2c-php-7.1.21...
moving /nix/store/kzml295iy66wzifhsmh0v2wladph1x2c-php-7.1.21/sbin/* to /nix/store/kzml295iy66wzifhsmh0v2wladph1x2c-php-7.1.21/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/zpzi8088yll14lykmw7sy2qi6w3ji9ba-php-7.1.21-dev
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/zpzi8088yll14lykmw7sy2qi6w3ji9ba-php-7.1.21-dev
checking for references to /build in /nix/store/zpzi8088yll14lykmw7sy2qi6w3ji9ba-php-7.1.21-dev...
/nix/store/kzml295iy66wzifhsmh0v2wladph1x2c-php-7.1.21
```
