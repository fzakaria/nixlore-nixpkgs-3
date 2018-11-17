From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Fix CVE-2018-17082 (release-18.09)
Date: Sat, 17 Nov 2018 15:29:10 +0000
Message-ID: <50505.c439625351@nixpkgs.nixlore.dev>
In-Reply-To: <50505@nixpkgs.nixlore.dev>
References: <50505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50505#issuecomment-439625351
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50505&attempt_id=ecc02e12-5b45-46c0-8d51-8080880b98dc)

Attempted: php71, php72

Partial log (click to expand)
```
/nix/store/3ra8ml2afilrmay5x0b77vy8x2l279bb-php-7.2.12/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/3ra8ml2afilrmay5x0b77vy8x2l279bb-php-7.2.12/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/3ra8ml2afilrmay5x0b77vy8x2l279bb-php-7.2.12...
moving /nix/store/3ra8ml2afilrmay5x0b77vy8x2l279bb-php-7.2.12/sbin/* to /nix/store/3ra8ml2afilrmay5x0b77vy8x2l279bb-php-7.2.12/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/dvx6nsvir2imrkwrn44hqg71h3i3vkyf-php-7.2.12-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/dvx6nsvir2imrkwrn44hqg71h3i3vkyf-php-7.2.12-dev
checking for references to /build in /nix/store/dvx6nsvir2imrkwrn44hqg71h3i3vkyf-php-7.2.12-dev...
/nix/store/yspq8pl08lhyvp5x8ppzakbnanqp4jn0-php-7.1.24
/nix/store/3ra8ml2afilrmay5x0b77vy8x2l279bb-php-7.2.12
```
