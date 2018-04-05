From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: 7.0.28 -> 7.0.29, 7.1.15 -> 7.1.16, 5.6.34 -> 5.6.35
Date: Thu, 05 Apr 2018 08:22:56 +0000
Message-ID: <38195.c378857766@nixpkgs.nixlore.dev>
In-Reply-To: <38195@nixpkgs.nixlore.dev>
References: <38195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38195#issuecomment-378857766
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38195&attempt_id=9c81ab7b-3a42-402a-aace-4338e0d2aad9)

Attempted: php70, php71, php56

Partial log (click to expand)
```
/nix/store/qwhlirrj9ad2jiq7irhkgvp331x4svv6-php-7.1.16/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-php-7.1.16.drv-0 in /nix/store/qwhlirrj9ad2jiq7irhkgvp331x4svv6-php-7.1.16...
moving /nix/store/qwhlirrj9ad2jiq7irhkgvp331x4svv6-php-7.1.16/sbin/* to /nix/store/qwhlirrj9ad2jiq7irhkgvp331x4svv6-php-7.1.16/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/91ack7rls09hqjz9kz3hbmspfybqx85r-php-7.1.16-dev
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/91ack7rls09hqjz9kz3hbmspfybqx85r-php-7.1.16-dev
checking for references to /tmp/nix-build-php-7.1.16.drv-0 in /nix/store/91ack7rls09hqjz9kz3hbmspfybqx85r-php-7.1.16-dev...
/nix/store/mxvswbn8cw4zpf0bp4q14r3g87smvlgc-php-7.0.29
/nix/store/qwhlirrj9ad2jiq7irhkgvp331x4svv6-php-7.1.16
/nix/store/0fcvx4miwjqbq895119ihvl2jzm4jkyy-php-5.6.35
```
