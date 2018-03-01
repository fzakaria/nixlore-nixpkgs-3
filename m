From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Upgrades of some userspace utils for PHP
Date: Thu, 01 Mar 2018 19:28:15 +0000
Message-ID: <36185.c369702772@nixpkgs.nixlore.dev>
In-Reply-To: <36185@nixpkgs.nixlore.dev>
References: <36185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36185#issuecomment-369702772
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36185&attempt_id=b0ccb125-c4e5-4f23-95a7-f9326c5513ce)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v6jrig12sxdc3hl8z6zk91913g1i8drr-php-parallel-lint-1.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/v6jrig12sxdc3hl8z6zk91913g1i8drr-php-parallel-lint-1.0.0/libexec  /nix/store/v6jrig12sxdc3hl8z6zk91913g1i8drr-php-parallel-lint-1.0.0/bin 
patching script interpreter paths in /nix/store/v6jrig12sxdc3hl8z6zk91913g1i8drr-php-parallel-lint-1.0.0
checking for references to /tmp/nix-build-php-parallel-lint-1.0.0.drv-0 in /nix/store/v6jrig12sxdc3hl8z6zk91913g1i8drr-php-parallel-lint-1.0.0...
/nix/store/axirdfi5jzfns7rlpmvm9j52phzqmff0-phpcs-3.2.3
/nix/store/ja0xrricw4qi3pil8a7bjzynldig350a-phpcbf-3.2.3
/nix/store/v6jrig12sxdc3hl8z6zk91913g1i8drr-php-parallel-lint-1.0.0
/nix/store/q5km06gm4hx19xmijh80x02dik742gp5-composer-1.6.3
```
