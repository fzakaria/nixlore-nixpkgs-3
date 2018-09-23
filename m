From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: set mysql socket path if mysql[i] or pdo_mysql support is enabled
Date: Sun, 23 Sep 2018 13:52:14 +0000
Message-ID: <47220.c423818110@nixpkgs.nixlore.dev>
In-Reply-To: <47220@nixpkgs.nixlore.dev>
References: <47220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47220#issuecomment-423818110
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47220&attempt_id=73209d1a-b2f9-4273-8f73-d205c81b0618)

Attempted: php

Partial log (click to expand)
```
/nix/store/4lk83gdydp2mwgs05467d21yr625z42p-php-7.2.10/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/4lk83gdydp2mwgs05467d21yr625z42p-php-7.2.10/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/4lk83gdydp2mwgs05467d21yr625z42p-php-7.2.10/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/4lk83gdydp2mwgs05467d21yr625z42p-php-7.2.10...
moving /nix/store/4lk83gdydp2mwgs05467d21yr625z42p-php-7.2.10/sbin/* to /nix/store/4lk83gdydp2mwgs05467d21yr625z42p-php-7.2.10/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/wcmw5llxjza4zs6gyab366gfk8m4vg76-php-7.2.10-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/wcmw5llxjza4zs6gyab366gfk8m4vg76-php-7.2.10-dev
checking for references to /build in /nix/store/wcmw5llxjza4zs6gyab366gfk8m4vg76-php-7.2.10-dev...
/nix/store/4lk83gdydp2mwgs05467d21yr625z42p-php-7.2.10
```
