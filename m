From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Fix CVE-2018-17082 (release-18.03)
Date: Sat, 17 Nov 2018 16:16:17 +0000
Message-ID: <50377.c439628535@nixpkgs.nixlore.dev>
In-Reply-To: <50377@nixpkgs.nixlore.dev>
References: <50377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50377#issuecomment-439628535
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50377&attempt_id=4ed24460-f2fa-4665-ab4c-dd16201e1d85)

Attempted: php

Partial log (click to expand)
```
/nix/store/g1h1q4axnqlgr0k8yvha4vjrcgi7v32z-php-7.2.12/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
/nix/store/g1h1q4axnqlgr0k8yvha4vjrcgi7v32z-php-7.2.12/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
/nix/store/g1h1q4axnqlgr0k8yvha4vjrcgi7v32z-php-7.2.12/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/g1h1q4axnqlgr0k8yvha4vjrcgi7v32z-php-7.2.12...
moving /nix/store/g1h1q4axnqlgr0k8yvha4vjrcgi7v32z-php-7.2.12/sbin/* to /nix/store/g1h1q4axnqlgr0k8yvha4vjrcgi7v32z-php-7.2.12/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/6gdr6x0flrxiqrpkpc1sy9x1l2rak09a-php-7.2.12-dev
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/6gdr6x0flrxiqrpkpc1sy9x1l2rak09a-php-7.2.12-dev
checking for references to /build in /nix/store/6gdr6x0flrxiqrpkpc1sy9x1l2rak09a-php-7.2.12-dev...
/nix/store/g1h1q4axnqlgr0k8yvha4vjrcgi7v32z-php-7.2.12
```
