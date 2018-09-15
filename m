From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php71: 7.1.21 -> 7.1.22
Date: Sat, 15 Sep 2018 13:07:27 +0000
Message-ID: <46697.c421567822@nixpkgs.nixlore.dev>
In-Reply-To: <46697@nixpkgs.nixlore.dev>
References: <46697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46697#issuecomment-421567822
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46697&attempt_id=97ac9eb2-c5c2-46d4-b161-82d42a89c303)

Attempted: php71

Partial log (click to expand)
```
/nix/store/fh2rz2r4zzyw4waki8iy4ymzsg3ilb0r-php-7.1.22/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/fh2rz2r4zzyw4waki8iy4ymzsg3ilb0r-php-7.1.22/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/fh2rz2r4zzyw4waki8iy4ymzsg3ilb0r-php-7.1.22/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/fh2rz2r4zzyw4waki8iy4ymzsg3ilb0r-php-7.1.22...
moving /nix/store/fh2rz2r4zzyw4waki8iy4ymzsg3ilb0r-php-7.1.22/sbin/* to /nix/store/fh2rz2r4zzyw4waki8iy4ymzsg3ilb0r-php-7.1.22/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/fzvg6yrvrbsrdwh8y48frx07dnkfdp46-php-7.1.22-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/fzvg6yrvrbsrdwh8y48frx07dnkfdp46-php-7.1.22-dev
checking for references to /build in /nix/store/fzvg6yrvrbsrdwh8y48frx07dnkfdp46-php-7.1.22-dev...
/nix/store/fh2rz2r4zzyw4waki8iy4ymzsg3ilb0r-php-7.1.22
```
