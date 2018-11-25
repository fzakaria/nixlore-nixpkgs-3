From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Fix CVE-2018-17082 (release-18.09)
Date: Sun, 25 Nov 2018 14:21:39 +0000
Message-ID: <50505.c441444122@nixpkgs.nixlore.dev>
In-Reply-To: <50505@nixpkgs.nixlore.dev>
References: <50505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50505#issuecomment-441444122
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50505&attempt_id=f1b9d288-0aa4-489a-81d8-7f8c0bf189ea)

Attempted: php

Partial log (click to expand)
```
/nix/store/4gskpp3jvc3ykpcv2zks1l6f5hgwzv3p-php-7.2.12/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/4gskpp3jvc3ykpcv2zks1l6f5hgwzv3p-php-7.2.12/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/4gskpp3jvc3ykpcv2zks1l6f5hgwzv3p-php-7.2.12/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/4gskpp3jvc3ykpcv2zks1l6f5hgwzv3p-php-7.2.12...
moving /nix/store/4gskpp3jvc3ykpcv2zks1l6f5hgwzv3p-php-7.2.12/sbin/* to /nix/store/4gskpp3jvc3ykpcv2zks1l6f5hgwzv3p-php-7.2.12/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/v2xjndcy1h6v7l5lkm79217mnc9qy0ch-php-7.2.12-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/v2xjndcy1h6v7l5lkm79217mnc9qy0ch-php-7.2.12-dev
checking for references to /build in /nix/store/v2xjndcy1h6v7l5lkm79217mnc9qy0ch-php-7.2.12-dev...
/nix/store/4gskpp3jvc3ykpcv2zks1l6f5hgwzv3p-php-7.2.12
```
