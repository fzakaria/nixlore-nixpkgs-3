From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update all supported postgresql versions (Fixes CVE-2018-16850)
Date: Thu, 08 Nov 2018 15:11:20 +0000
Message-ID: <49906.c437029755@nixpkgs.nixlore.dev>
In-Reply-To: <49906@nixpkgs.nixlore.dev>
References: <49906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49906#issuecomment-437029755
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49906&attempt_id=3cc56a06-a658-4fb5-a914-5f72c495aa21)

Attempted: postgresql_10, postgresql_11, postgresql_9_3, postgresql_9_4, postgresql_9_5, postgresql_9_6

Partial log (click to expand)
```
checking for references to /build in /nix/store/5lnvs61q66ysq3napnc3sz0lalk4gsll-postgresql-9.6.11-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/xd6f2vazmxfvf9d1cl4fi7d2nsm4hcgb-postgresql-9.6.11-doc
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/xd6f2vazmxfvf9d1cl4fi7d2nsm4hcgb-postgresql-9.6.11-doc
checking for references to /build in /nix/store/xd6f2vazmxfvf9d1cl4fi7d2nsm4hcgb-postgresql-9.6.11-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/ivd3cg0i3wc86df9p2j85n8vdir0kcim-postgresql-9.6.11-man
gzipping man pages under /nix/store/ivd3cg0i3wc86df9p2j85n8vdir0kcim-postgresql-9.6.11-man/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ivd3cg0i3wc86df9p2j85n8vdir0kcim-postgresql-9.6.11-man
checking for references to /build in /nix/store/ivd3cg0i3wc86df9p2j85n8vdir0kcim-postgresql-9.6.11-man...
```
