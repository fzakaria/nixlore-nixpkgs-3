From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysqltuner: 1.6.18 -> 1.7.13
Date: Mon, 19 Nov 2018 08:43:23 +0000
Message-ID: <50689.c439813268@nixpkgs.nixlore.dev>
In-Reply-To: <50689@nixpkgs.nixlore.dev>
References: <50689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50689#issuecomment-439813268
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50689&attempt_id=4c4901cb-b31d-4a64-b81a-de86afa3255c)

Attempted: mysqltuner

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mikvfx8srmg9ycxwg3dahpp5pm0wky6w-mysqltuner-1.7.13
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mikvfx8srmg9ycxwg3dahpp5pm0wky6w-mysqltuner-1.7.13/bin
patching script interpreter paths in /nix/store/mikvfx8srmg9ycxwg3dahpp5pm0wky6w-mysqltuner-1.7.13
/nix/store/mikvfx8srmg9ycxwg3dahpp5pm0wky6w-mysqltuner-1.7.13/bin/mysqltuner: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/0ingn8cwwnl84i374hcl6nafsm2c5m2p-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/mikvfx8srmg9ycxwg3dahpp5pm0wky6w-mysqltuner-1.7.13...
/nix/store/mikvfx8srmg9ycxwg3dahpp5pm0wky6w-mysqltuner-1.7.13
```
