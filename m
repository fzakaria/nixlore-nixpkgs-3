From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update all supported postgresql versions (Fixes CVE-2018-16850)
Date: Thu, 08 Nov 2018 15:02:00 +0000
Message-ID: <49906.c437026360@nixpkgs.nixlore.dev>
In-Reply-To: <49906@nixpkgs.nixlore.dev>
References: <49906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49906#issuecomment-437026360
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49906&attempt_id=a27f7d44-c120-41ae-bd48-ad4870f5cea7)

Attempted: postgresql_10, postgresql_11, postgresql_9_3, postgresql_9_4, postgresql_9_5, postgresql_9_6

Partial log (click to expand)
```
checking for references to /build in /nix/store/2yfsndf94xzw0lw1l9yr0ja48jw2ramk-postgresql-9.6.11-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/w8bcbwcmdnrmg0wg87gnw6rl13qrl76c-postgresql-9.6.11-doc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/w8bcbwcmdnrmg0wg87gnw6rl13qrl76c-postgresql-9.6.11-doc
checking for references to /build in /nix/store/w8bcbwcmdnrmg0wg87gnw6rl13qrl76c-postgresql-9.6.11-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/02vza0iqjysf9kr41wqx0n5dr7ywpa2p-postgresql-9.6.11-man
gzipping man pages under /nix/store/02vza0iqjysf9kr41wqx0n5dr7ywpa2p-postgresql-9.6.11-man/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/02vza0iqjysf9kr41wqx0n5dr7ywpa2p-postgresql-9.6.11-man
checking for references to /build in /nix/store/02vza0iqjysf9kr41wqx0n5dr7ywpa2p-postgresql-9.6.11-man...
```
