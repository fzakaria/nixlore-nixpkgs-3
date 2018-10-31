From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: 4.24 -> 4.25
Date: Wed, 31 Oct 2018 13:14:58 +0000
Message-ID: <49518.c434681875@nixpkgs.nixlore.dev>
In-Reply-To: <49518@nixpkgs.nixlore.dev>
References: <49518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49518#issuecomment-434681875
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49518&attempt_id=a8c3b190-c370-45b9-853c-cd0e17d3f64d)

Attempted: strace

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ng9srswaw4mjv8yajxz0fz64kzs0p5qj-strace-4.25
shrinking /nix/store/ng9srswaw4mjv8yajxz0fz64kzs0p5qj-strace-4.25/bin/strace
gzipping man pages under /nix/store/ng9srswaw4mjv8yajxz0fz64kzs0p5qj-strace-4.25/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ng9srswaw4mjv8yajxz0fz64kzs0p5qj-strace-4.25/bin
patching script interpreter paths in /nix/store/ng9srswaw4mjv8yajxz0fz64kzs0p5qj-strace-4.25
/nix/store/ng9srswaw4mjv8yajxz0fz64kzs0p5qj-strace-4.25/bin/strace-log-merge: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/ng9srswaw4mjv8yajxz0fz64kzs0p5qj-strace-4.25/bin/strace-graph: interpreter directive changed from "/usr/bin/perl" to "/nix/store/bzgcpj9fijmlxgjaa72fjys7m3ycijy8-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/ng9srswaw4mjv8yajxz0fz64kzs0p5qj-strace-4.25...
/nix/store/ng9srswaw4mjv8yajxz0fz64kzs0p5qj-strace-4.25
```
