From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: get rid of composableDerivation
Date: Thu, 26 Jul 2018 10:16:47 +0000
Message-ID: <43900.c408049682@nixpkgs.nixlore.dev>
In-Reply-To: <43900@nixpkgs.nixlore.dev>
References: <43900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43900#issuecomment-408049682
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43900&attempt_id=5b2e9c78-22ff-491c-a1fa-bd0d64db23d6)

Attempted: php

Partial log (click to expand)
```
/nix/store/vp62xclhpfmn297gasv1ca33yk5m7y7v-php-7.2.7/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/n86k15k75jfjqx7k4lzprj055pm7ssjn-bash-4.4-p23/bin/sh"
/nix/store/vp62xclhpfmn297gasv1ca33yk5m7y7v-php-7.2.7/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/n86k15k75jfjqx7k4lzprj055pm7ssjn-bash-4.4-p23/bin/sh"
/nix/store/vp62xclhpfmn297gasv1ca33yk5m7y7v-php-7.2.7/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/n86k15k75jfjqx7k4lzprj055pm7ssjn-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/vp62xclhpfmn297gasv1ca33yk5m7y7v-php-7.2.7...
moving /nix/store/vp62xclhpfmn297gasv1ca33yk5m7y7v-php-7.2.7/sbin/* to /nix/store/vp62xclhpfmn297gasv1ca33yk5m7y7v-php-7.2.7/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/ajkcdf70n9ach76di226bkigz8byv8nc-php-7.2.7-dev
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ajkcdf70n9ach76di226bkigz8byv8nc-php-7.2.7-dev
checking for references to /build in /nix/store/ajkcdf70n9ach76di226bkigz8byv8nc-php-7.2.7-dev...
/nix/store/vp62xclhpfmn297gasv1ca33yk5m7y7v-php-7.2.7
```
