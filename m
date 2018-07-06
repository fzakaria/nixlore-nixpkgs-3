From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riemann_c_client: 1.10.1 -> 1.10.2
Date: Fri, 06 Jul 2018 18:34:27 +0000
Message-ID: <42961.c403114189@nixpkgs.nixlore.dev>
In-Reply-To: <42961@nixpkgs.nixlore.dev>
References: <42961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42961#issuecomment-403114189
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42961&attempt_id=c20d8f47-48cb-494b-a37f-65b149f9319e)

Attempted: syslogng

Partial log (click to expand)
```
/nix/store/qa6yxd6z2hlwkxjd1crm5pikzxi5yqhd-syslog-ng-3.16.1/sbin/syslog-ng-debun: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/qa6yxd6z2hlwkxjd1crm5pikzxi5yqhd-syslog-ng-3.16.1/bin/update-patterndb: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/qa6yxd6z2hlwkxjd1crm5pikzxi5yqhd-syslog-ng-3.16.1...
moving /nix/store/qa6yxd6z2hlwkxjd1crm5pikzxi5yqhd-syslog-ng-3.16.1/sbin/* to /nix/store/qa6yxd6z2hlwkxjd1crm5pikzxi5yqhd-syslog-ng-3.16.1/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/rjmgfi33h3n4s9329mq2j9jn5lwjrqlr-syslog-ng-3.16.1-man
gzipping man pages under /nix/store/rjmgfi33h3n4s9329mq2j9jn5lwjrqlr-syslog-ng-3.16.1-man/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/rjmgfi33h3n4s9329mq2j9jn5lwjrqlr-syslog-ng-3.16.1-man
checking for references to /build in /nix/store/rjmgfi33h3n4s9329mq2j9jn5lwjrqlr-syslog-ng-3.16.1-man...
/nix/store/qa6yxd6z2hlwkxjd1crm5pikzxi5yqhd-syslog-ng-3.16.1
```
