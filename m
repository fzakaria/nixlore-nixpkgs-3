From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 7.2.11 -> 7.2.12
Date: Fri, 09 Nov 2018 12:10:55 +0000
Message-ID: <50014.c437341782@nixpkgs.nixlore.dev>
In-Reply-To: <50014@nixpkgs.nixlore.dev>
References: <50014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50014#issuecomment-437341782
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50014&attempt_id=4721fa3f-7f39-4f3b-822c-853ee994ab7f)

Attempted: php

Partial log (click to expand)
```
/nix/store/hj62f9gc3jbhj10133bri1gbgbzjz1kz-php-7.2.12/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/hj62f9gc3jbhj10133bri1gbgbzjz1kz-php-7.2.12/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/hj62f9gc3jbhj10133bri1gbgbzjz1kz-php-7.2.12/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/hj62f9gc3jbhj10133bri1gbgbzjz1kz-php-7.2.12...
moving /nix/store/hj62f9gc3jbhj10133bri1gbgbzjz1kz-php-7.2.12/sbin/* to /nix/store/hj62f9gc3jbhj10133bri1gbgbzjz1kz-php-7.2.12/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/xnx8rsgr4v373kjrqgd6sl1zjl0011ij-php-7.2.12-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/xnx8rsgr4v373kjrqgd6sl1zjl0011ij-php-7.2.12-dev
checking for references to /build in /nix/store/xnx8rsgr4v373kjrqgd6sl1zjl0011ij-php-7.2.12-dev...
/nix/store/hj62f9gc3jbhj10133bri1gbgbzjz1kz-php-7.2.12
```
