From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: added argon2 option for php 7.2+
Date: Mon, 17 Sep 2018 15:55:43 +0000
Message-ID: <46785.c422071683@nixpkgs.nixlore.dev>
In-Reply-To: <46785@nixpkgs.nixlore.dev>
References: <46785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46785#issuecomment-422071683
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46785&attempt_id=11b8b59f-4d28-4b5f-a9d1-012a8941b2b5)

Attempted: php72

Partial log (click to expand)
```
/nix/store/kri8ivhzv0zixxzhgqyg6w33b67srm1x-php-7.2.10/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/kri8ivhzv0zixxzhgqyg6w33b67srm1x-php-7.2.10/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/kri8ivhzv0zixxzhgqyg6w33b67srm1x-php-7.2.10/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/kri8ivhzv0zixxzhgqyg6w33b67srm1x-php-7.2.10...
moving /nix/store/kri8ivhzv0zixxzhgqyg6w33b67srm1x-php-7.2.10/sbin/* to /nix/store/kri8ivhzv0zixxzhgqyg6w33b67srm1x-php-7.2.10/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/0ad4k29fbz1pp4mc36q7vpv2z6c1hhay-php-7.2.10-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/0ad4k29fbz1pp4mc36q7vpv2z6c1hhay-php-7.2.10-dev
checking for references to /build in /nix/store/0ad4k29fbz1pp4mc36q7vpv2z6c1hhay-php-7.2.10-dev...
/nix/store/kri8ivhzv0zixxzhgqyg6w33b67srm1x-php-7.2.10
```
