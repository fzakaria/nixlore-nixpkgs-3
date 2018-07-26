From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: get rid of composableDerivation
Date: Thu, 26 Jul 2018 10:09:51 +0000
Message-ID: <43900.c408048007@nixpkgs.nixlore.dev>
In-Reply-To: <43900@nixpkgs.nixlore.dev>
References: <43900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43900#issuecomment-408048007
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43900&attempt_id=756187ee-3944-463c-bbff-fde760ee77eb)

Attempted: php

Partial log (click to expand)
```
/nix/store/lwg4hd69b3fz2iwxyq45rl7jiw0802p7-php-7.2.7/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/fcyxw5aslw3a82p33x5lhckj0mr6g1s4-bash-4.4-p23/bin/sh"
/nix/store/lwg4hd69b3fz2iwxyq45rl7jiw0802p7-php-7.2.7/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/fcyxw5aslw3a82p33x5lhckj0mr6g1s4-bash-4.4-p23/bin/sh"
/nix/store/lwg4hd69b3fz2iwxyq45rl7jiw0802p7-php-7.2.7/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/fcyxw5aslw3a82p33x5lhckj0mr6g1s4-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/lwg4hd69b3fz2iwxyq45rl7jiw0802p7-php-7.2.7...
moving /nix/store/lwg4hd69b3fz2iwxyq45rl7jiw0802p7-php-7.2.7/sbin/* to /nix/store/lwg4hd69b3fz2iwxyq45rl7jiw0802p7-php-7.2.7/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/kzflsxd0agbrcya4y0w2rndx1vvsa20z-php-7.2.7-dev
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/kzflsxd0agbrcya4y0w2rndx1vvsa20z-php-7.2.7-dev
checking for references to /build in /nix/store/kzflsxd0agbrcya4y0w2rndx1vvsa20z-php-7.2.7-dev...
/nix/store/lwg4hd69b3fz2iwxyq45rl7jiw0802p7-php-7.2.7
```
