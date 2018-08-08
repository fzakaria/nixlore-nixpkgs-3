From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rt: 4.4.2 -> 4.4.3
Date: Wed, 08 Aug 2018 08:27:16 +0000
Message-ID: <44685.c411328607@nixpkgs.nixlore.dev>
In-Reply-To: <44685@nixpkgs.nixlore.dev>
References: <44685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44685#issuecomment-411328607
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44685&attempt_id=269a1c41-3c56-4be0-8717-5420247fbe30)

Attempted: rt

Partial log (click to expand)
```
 'make initialize-database'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w9bl19x0jsnmr9asch8ykm8hy1lasp73-rt-4.4.3
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w9bl19x0jsnmr9asch8ykm8hy1lasp73-rt-4.4.3/lib  /nix/store/w9bl19x0jsnmr9asch8ykm8hy1lasp73-rt-4.4.3/bin  /nix/store/w9bl19x0jsnmr9asch8ykm8hy1lasp73-rt-4.4.3/sbin
patching script interpreter paths in /nix/store/w9bl19x0jsnmr9asch8ykm8hy1lasp73-rt-4.4.3
/nix/store/w9bl19x0jsnmr9asch8ykm8hy1lasp73-rt-4.4.3/etc/upgrade/upgrade-mysql-schema.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/9wd0qq24kqkn0jrz1kzh293k5p869im9-perl-5.24.4/bin/perl"
checking for references to /build in /nix/store/w9bl19x0jsnmr9asch8ykm8hy1lasp73-rt-4.4.3...
moving /nix/store/w9bl19x0jsnmr9asch8ykm8hy1lasp73-rt-4.4.3/sbin/* to /nix/store/w9bl19x0jsnmr9asch8ykm8hy1lasp73-rt-4.4.3/bin
/nix/store/w9bl19x0jsnmr9asch8ykm8hy1lasp73-rt-4.4.3
```
