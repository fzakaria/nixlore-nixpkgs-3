From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] PostgreSQL 10.5, 9.6.10, 9.5.14, 9.4.19 & 9.3.24 updates.
Date: Thu, 16 Aug 2018 20:33:55 +0000
Message-ID: <45146.c413675915@nixpkgs.nixlore.dev>
In-Reply-To: <45146@nixpkgs.nixlore.dev>
References: <45146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45146#issuecomment-413675915
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45146&attempt_id=3132cbbe-8ef6-4cb2-a79f-1571c092578b)

Attempted: postgresql100, postgresql93, postgresql94, postgresql95, postgresql96

Partial log (click to expand)
```
checking for references to /build in /nix/store/ahirg9dm1885bca8x6rr7bh4wmjvjvx8-postgresql-9.6.10-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/dcfs2pqnfshi86pr8xkbjfidmh3353xb-postgresql-9.6.10-doc
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/dcfs2pqnfshi86pr8xkbjfidmh3353xb-postgresql-9.6.10-doc
checking for references to /build in /nix/store/dcfs2pqnfshi86pr8xkbjfidmh3353xb-postgresql-9.6.10-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/cpg972xhlwy7bazfc9ikmnssz8n2nccd-postgresql-9.6.10-man
gzipping man pages under /nix/store/cpg972xhlwy7bazfc9ikmnssz8n2nccd-postgresql-9.6.10-man/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/cpg972xhlwy7bazfc9ikmnssz8n2nccd-postgresql-9.6.10-man
checking for references to /build in /nix/store/cpg972xhlwy7bazfc9ikmnssz8n2nccd-postgresql-9.6.10-man...
```
