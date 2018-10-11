From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] apacheHttpd: 2.4.33 -> 2.4.35
Date: Thu, 11 Oct 2018 21:50:10 +0000
Message-ID: <48238.c429131044@nixpkgs.nixlore.dev>
In-Reply-To: <48238@nixpkgs.nixlore.dev>
References: <48238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48238#issuecomment-429131044
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48238&attempt_id=85d68619-847d-49b3-8f1a-dbb88acc6c28)

Attempted: apacheHttpd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/46j2m5a4cgz2c4m5434y5nzzvxcjnp2r-apache-httpd-2.4.35-man
gzipping man pages under /nix/store/46j2m5a4cgz2c4m5434y5nzzvxcjnp2r-apache-httpd-2.4.35-man/share/man/
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/46j2m5a4cgz2c4m5434y5nzzvxcjnp2r-apache-httpd-2.4.35-man
checking for references to /build in /nix/store/46j2m5a4cgz2c4m5434y5nzzvxcjnp2r-apache-httpd-2.4.35-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/k75nkwimnjd61cmla0jgwd5q1b2gysg2-apache-httpd-2.4.35-doc
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/k75nkwimnjd61cmla0jgwd5q1b2gysg2-apache-httpd-2.4.35-doc
checking for references to /build in /nix/store/k75nkwimnjd61cmla0jgwd5q1b2gysg2-apache-httpd-2.4.35-doc...
/nix/store/zgdljrdzv8vdgxra78s5y396r8axzrsz-apache-httpd-2.4.35
```
