From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libivykis: 0.42.1 -> 0.42.2
Date: Sun, 08 Jul 2018 21:53:18 +0000
Message-ID: <42991.c403320085@nixpkgs.nixlore.dev>
In-Reply-To: <42991@nixpkgs.nixlore.dev>
References: <42991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42991#issuecomment-403320085
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42991&attempt_id=ee805d05-aa22-449f-838e-26c2e6979615)

Attempted: syslogng

Partial log (click to expand)
```
/nix/store/pfs2fqdsbrlwjqmmrdv3nw402glqd0y7-syslog-ng-3.16.1/bin/update-patterndb: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/pfs2fqdsbrlwjqmmrdv3nw402glqd0y7-syslog-ng-3.16.1/sbin/syslog-ng-debun: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/pfs2fqdsbrlwjqmmrdv3nw402glqd0y7-syslog-ng-3.16.1...
moving /nix/store/pfs2fqdsbrlwjqmmrdv3nw402glqd0y7-syslog-ng-3.16.1/sbin/* to /nix/store/pfs2fqdsbrlwjqmmrdv3nw402glqd0y7-syslog-ng-3.16.1/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/0xhzmr1nvd5varq0dmvr9m5aw1l39gxg-syslog-ng-3.16.1-man
gzipping man pages under /nix/store/0xhzmr1nvd5varq0dmvr9m5aw1l39gxg-syslog-ng-3.16.1-man/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/0xhzmr1nvd5varq0dmvr9m5aw1l39gxg-syslog-ng-3.16.1-man
checking for references to /build in /nix/store/0xhzmr1nvd5varq0dmvr9m5aw1l39gxg-syslog-ng-3.16.1-man...
/nix/store/pfs2fqdsbrlwjqmmrdv3nw402glqd0y7-syslog-ng-3.16.1
```
