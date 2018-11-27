From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [18.09] php: 7.2.10 -> 7.2.12, 7.1.22 -> 7.1.24 (CVE-2018-17082)
Date: Tue, 27 Nov 2018 23:09:31 +0000
Message-ID: <51092.c442253640@nixpkgs.nixlore.dev>
In-Reply-To: <51092@nixpkgs.nixlore.dev>
References: <51092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51092#issuecomment-442253640
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51092&attempt_id=3ef12437-f969-43ea-b446-a334c63bbef3)

Attempted: php71, php72

The following builds were skipped because they don't evaluate on aarch64-linux: nixosTests.elk

Partial log (click to expand)
```
/nix/store/3q4gidhkrlx3bpihjll35zkrlr29lih6-php-7.2.12/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/3q4gidhkrlx3bpihjll35zkrlr29lih6-php-7.2.12/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/3q4gidhkrlx3bpihjll35zkrlr29lih6-php-7.2.12...
moving /nix/store/3q4gidhkrlx3bpihjll35zkrlr29lih6-php-7.2.12/sbin/* to /nix/store/3q4gidhkrlx3bpihjll35zkrlr29lih6-php-7.2.12/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/j7qyszxm85nivy5car10sx42y9l1qyay-php-7.2.12-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/j7qyszxm85nivy5car10sx42y9l1qyay-php-7.2.12-dev
checking for references to /build in /nix/store/j7qyszxm85nivy5car10sx42y9l1qyay-php-7.2.12-dev...
/nix/store/jz96qq7z66c9s86nl4k4x7za93k0mllq-php-7.1.24
/nix/store/3q4gidhkrlx3bpihjll35zkrlr29lih6-php-7.2.12
```
