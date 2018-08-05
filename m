From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 5.6.36 -> 5.6.37, 7.0.30 -> 7.0.31
Date: Sun, 05 Aug 2018 23:00:15 +0000
Message-ID: <44525.c410554751@nixpkgs.nixlore.dev>
In-Reply-To: <44525@nixpkgs.nixlore.dev>
References: <44525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44525#issuecomment-410554751
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44525&attempt_id=99dbd1e5-be7c-44eb-b9e5-303cd123d39c)

Attempted: php56, php70

Partial log (click to expand)
```
/nix/store/gwwmmcipzvbdqp7spi7h04h3vfn8bamx-php-7.0.31/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
/nix/store/gwwmmcipzvbdqp7spi7h04h3vfn8bamx-php-7.0.31/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/gwwmmcipzvbdqp7spi7h04h3vfn8bamx-php-7.0.31...
moving /nix/store/gwwmmcipzvbdqp7spi7h04h3vfn8bamx-php-7.0.31/sbin/* to /nix/store/gwwmmcipzvbdqp7spi7h04h3vfn8bamx-php-7.0.31/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/ynmdbpidanykdnfy57g4nnfzkdxhg51n-php-7.0.31-dev
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/ynmdbpidanykdnfy57g4nnfzkdxhg51n-php-7.0.31-dev
checking for references to /build in /nix/store/ynmdbpidanykdnfy57g4nnfzkdxhg51n-php-7.0.31-dev...
/nix/store/1dfi0s4d2vrjag5y5gciw6c6al017b4v-php-5.6.37
/nix/store/gwwmmcipzvbdqp7spi7h04h3vfn8bamx-php-7.0.31
```
