From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Fix CVE-2018-17082 (nixos-unstable)
Date: Sun, 25 Nov 2018 14:10:07 +0000
Message-ID: <50511.c441443297@nixpkgs.nixlore.dev>
In-Reply-To: <50511@nixpkgs.nixlore.dev>
References: <50511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50511#issuecomment-441443297
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50511&attempt_id=33114ca9-fa55-44bc-b48b-1443ed309220)

Attempted: php

Partial log (click to expand)
```
/nix/store/bm6yqn88skmdp2a7w9lrc0abawai52js-php-7.2.12/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/sh"
/nix/store/bm6yqn88skmdp2a7w9lrc0abawai52js-php-7.2.12/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/sh"
/nix/store/bm6yqn88skmdp2a7w9lrc0abawai52js-php-7.2.12/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/bm6yqn88skmdp2a7w9lrc0abawai52js-php-7.2.12...
moving /nix/store/bm6yqn88skmdp2a7w9lrc0abawai52js-php-7.2.12/sbin/* to /nix/store/bm6yqn88skmdp2a7w9lrc0abawai52js-php-7.2.12/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/kr0bbcgkpxgiajg19kpgbx3l4yi1g1nj-php-7.2.12-dev
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/kr0bbcgkpxgiajg19kpgbx3l4yi1g1nj-php-7.2.12-dev
checking for references to /build in /nix/store/kr0bbcgkpxgiajg19kpgbx3l4yi1g1nj-php-7.2.12-dev...
/nix/store/bm6yqn88skmdp2a7w9lrc0abawai52js-php-7.2.12
```
