From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update all supported postgresql versions (Fixes CVE-2018-16850)
Date: Fri, 09 Nov 2018 09:25:12 +0000
Message-ID: <49906.c437300844@nixpkgs.nixlore.dev>
In-Reply-To: <49906@nixpkgs.nixlore.dev>
References: <49906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49906#issuecomment-437300844
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49906&attempt_id=cb9bac8a-3dbc-4874-a365-d66b23d1d6bc)

Attempted: postgresql_10, postgresql_11, postgresql_9_3, postgresql_9_4, postgresql_9_5, postgresql_9_6

Partial log (click to expand)
```
checking for references to /build in /nix/store/7n26qdcrsr58g5yzfkhgnkd3digy4p03-postgresql-9.6.11-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/bhrpin5scc2ky1bmfq6icykg9cxdnmc1-postgresql-9.6.11-doc
strip is /nix/store/xzn29jrdk6czmx5qai15v6hwsrxviw4c-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/bhrpin5scc2ky1bmfq6icykg9cxdnmc1-postgresql-9.6.11-doc
checking for references to /build in /nix/store/bhrpin5scc2ky1bmfq6icykg9cxdnmc1-postgresql-9.6.11-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/bzyw1biggyhndrccrkrxf5bdpcbrln05-postgresql-9.6.11-man
gzipping man pages under /nix/store/bzyw1biggyhndrccrkrxf5bdpcbrln05-postgresql-9.6.11-man/share/man/
strip is /nix/store/xzn29jrdk6czmx5qai15v6hwsrxviw4c-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/bzyw1biggyhndrccrkrxf5bdpcbrln05-postgresql-9.6.11-man
checking for references to /build in /nix/store/bzyw1biggyhndrccrkrxf5bdpcbrln05-postgresql-9.6.11-man...
```
