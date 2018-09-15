From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.03] php: 5.6.37 -> 5.6.38, 7.0.31 -> 7.0.32
Date: Sat, 15 Sep 2018 20:23:38 +0000
Message-ID: <46717.c421629036@nixpkgs.nixlore.dev>
In-Reply-To: <46717@nixpkgs.nixlore.dev>
References: <46717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46717#issuecomment-421629036
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46717&attempt_id=81d968f1-e15e-42eb-b549-3f3c20bc5d0f)

Attempted: php56, php70

Partial log (click to expand)
```
/nix/store/mfyjg5zy1p2v4ppdjy92bdva1kqhdyqg-php-7.0.32/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
/nix/store/mfyjg5zy1p2v4ppdjy92bdva1kqhdyqg-php-7.0.32/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/mfyjg5zy1p2v4ppdjy92bdva1kqhdyqg-php-7.0.32...
moving /nix/store/mfyjg5zy1p2v4ppdjy92bdva1kqhdyqg-php-7.0.32/sbin/* to /nix/store/mfyjg5zy1p2v4ppdjy92bdva1kqhdyqg-php-7.0.32/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/k7zv7z3y9nibahv6sls40n0iiligdmvv-php-7.0.32-dev
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/k7zv7z3y9nibahv6sls40n0iiligdmvv-php-7.0.32-dev
checking for references to /build in /nix/store/k7zv7z3y9nibahv6sls40n0iiligdmvv-php-7.0.32-dev...
/nix/store/ndaqr3avlsrmryc2zm0il9mjzxyjf27v-php-5.6.38
/nix/store/mfyjg5zy1p2v4ppdjy92bdva1kqhdyqg-php-7.0.32
```
