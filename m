From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: 7.2.2 -> 7.2.3
Date: Fri, 02 Mar 2018 06:20:11 +0000
Message-ID: <36193.c369833013@nixpkgs.nixlore.dev>
In-Reply-To: <36193@nixpkgs.nixlore.dev>
References: <36193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36193#issuecomment-369833013
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36193&attempt_id=15a4353f-7b68-45f0-9983-b3d9f2fba55d)

Partial log (click to expand)
```
/nix/store/ialraji2l8jyvc5yicbp025lnix24c73-php-7.2.3/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/ialraji2l8jyvc5yicbp025lnix24c73-php-7.2.3/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/ialraji2l8jyvc5yicbp025lnix24c73-php-7.2.3/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-php-7.2.3.drv-0 in /nix/store/ialraji2l8jyvc5yicbp025lnix24c73-php-7.2.3...
moving /nix/store/ialraji2l8jyvc5yicbp025lnix24c73-php-7.2.3/sbin/* to /nix/store/ialraji2l8jyvc5yicbp025lnix24c73-php-7.2.3/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/z52mh29l6js96ps4y1nm6g39vg7rp6hf-php-7.2.3-dev
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/z52mh29l6js96ps4y1nm6g39vg7rp6hf-php-7.2.3-dev
checking for references to /tmp/nix-build-php-7.2.3.drv-0 in /nix/store/z52mh29l6js96ps4y1nm6g39vg7rp6hf-php-7.2.3-dev...
/nix/store/ialraji2l8jyvc5yicbp025lnix24c73-php-7.2.3
```
