From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 5.6.36 -> 5.6.37, 7.0.30 -> 7.0.31
Date: Sun, 05 Aug 2018 22:57:37 +0000
Message-ID: <44525.c410554620@nixpkgs.nixlore.dev>
In-Reply-To: <44525@nixpkgs.nixlore.dev>
References: <44525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44525#issuecomment-410554620
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44525&attempt_id=3d7d4c38-adf8-4c0b-9472-1d68c226d4ba)

Attempted: php56, php70

Partial log (click to expand)
```
/nix/store/avyd2spawkgkm1l747jvw05wiw7bjcb0-php-7.0.31/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
/nix/store/avyd2spawkgkm1l747jvw05wiw7bjcb0-php-7.0.31/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/avyd2spawkgkm1l747jvw05wiw7bjcb0-php-7.0.31...
moving /nix/store/avyd2spawkgkm1l747jvw05wiw7bjcb0-php-7.0.31/sbin/* to /nix/store/avyd2spawkgkm1l747jvw05wiw7bjcb0-php-7.0.31/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/xp30y715s80sls7w1m4lwf74hhaqnfn1-php-7.0.31-dev
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/xp30y715s80sls7w1m4lwf74hhaqnfn1-php-7.0.31-dev
checking for references to /build in /nix/store/xp30y715s80sls7w1m4lwf74hhaqnfn1-php-7.0.31-dev...
/nix/store/cspknnyawamh345pw3l4nipc1bz93i73-php-5.6.37
/nix/store/avyd2spawkgkm1l747jvw05wiw7bjcb0-php-7.0.31
```
