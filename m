From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: 7.2.8 -> 7.2.9
Date: Thu, 16 Aug 2018 22:06:04 +0000
Message-ID: <45159.c413698984@nixpkgs.nixlore.dev>
In-Reply-To: <45159@nixpkgs.nixlore.dev>
References: <45159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45159#issuecomment-413698984
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45159&attempt_id=f5141361-fbe6-425b-93c4-d22eb852a5cd)

Attempted: php

Partial log (click to expand)
```
/nix/store/jamnav8yf1q9sxk3z8jf1f2nbx0xby56-php-7.2.9/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/jamnav8yf1q9sxk3z8jf1f2nbx0xby56-php-7.2.9/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/jamnav8yf1q9sxk3z8jf1f2nbx0xby56-php-7.2.9/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/jamnav8yf1q9sxk3z8jf1f2nbx0xby56-php-7.2.9...
moving /nix/store/jamnav8yf1q9sxk3z8jf1f2nbx0xby56-php-7.2.9/sbin/* to /nix/store/jamnav8yf1q9sxk3z8jf1f2nbx0xby56-php-7.2.9/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/qag067ffl990za7fhmzap3c20ifk4za0-php-7.2.9-dev
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qag067ffl990za7fhmzap3c20ifk4za0-php-7.2.9-dev
checking for references to /build in /nix/store/qag067ffl990za7fhmzap3c20ifk4za0-php-7.2.9-dev...
/nix/store/jamnav8yf1q9sxk3z8jf1f2nbx0xby56-php-7.2.9
```
