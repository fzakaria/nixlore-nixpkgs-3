From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: 2.8.2 -> 2.8.3
Date: Wed, 14 Mar 2018 07:15:09 +0000
Message-ID: <36961.c372926120@nixpkgs.nixlore.dev>
In-Reply-To: <36961@nixpkgs.nixlore.dev>
References: <36961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36961#issuecomment-372926120
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36961&attempt_id=6bd774e3-f1c9-4af3-804e-601a0f9ba015)

Attempted: audit

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zbgwfg57bif5ss6i8r3zmy1nzvsxyj1y-audit-2.8.3/lib 
patching script interpreter paths in /nix/store/zbgwfg57bif5ss6i8r3zmy1nzvsxyj1y-audit-2.8.3
/nix/store/zbgwfg57bif5ss6i8r3zmy1nzvsxyj1y-audit-2.8.3/etc/rc.d/init.d/auditd: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /tmp/nix-build-audit-2.8.3.drv-0 in /nix/store/zbgwfg57bif5ss6i8r3zmy1nzvsxyj1y-audit-2.8.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/lsiy9j3sk8xxjmvm6sndhhn086kdcj9s-audit-2.8.3-man
gzipping man pages under /nix/store/lsiy9j3sk8xxjmvm6sndhhn086kdcj9s-audit-2.8.3-man/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/lsiy9j3sk8xxjmvm6sndhhn086kdcj9s-audit-2.8.3-man
checking for references to /tmp/nix-build-audit-2.8.3.drv-0 in /nix/store/lsiy9j3sk8xxjmvm6sndhhn086kdcj9s-audit-2.8.3-man...
```
