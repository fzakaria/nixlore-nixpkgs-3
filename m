From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m17n_db: 1.7.0 -> 1.8.0
Date: Wed, 21 Mar 2018 00:25:38 +0000
Message-ID: <37506.c374802175@nixpkgs.nixlore.dev>
In-Reply-To: <37506@nixpkgs.nixlore.dev>
References: <37506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37506#issuecomment-374802175
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37506&attempt_id=9a3c5522-e9f4-467b-b156-4c2538264a65)

Attempted: m17n_db

Partial log (click to expand)
```
make[1]: Leaving directory '/build/m17n-db-1.8.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yyihr4chb1vvm90wk8p06d5g0cndhx3w-m17n-db-1.8.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yyihr4chb1vvm90wk8p06d5g0cndhx3w-m17n-db-1.8.0/bin
patching script interpreter paths in /nix/store/yyihr4chb1vvm90wk8p06d5g0cndhx3w-m17n-db-1.8.0
/nix/store/yyihr4chb1vvm90wk8p06d5g0cndhx3w-m17n-db-1.8.0/bin/m17n-db: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/yyihr4chb1vvm90wk8p06d5g0cndhx3w-m17n-db-1.8.0/share/m17n/scripts/tbl2mim.awk: interpreter directive changed from "/usr/bin/gawk -f" to "/nix/store/vg2qyj3pkbczpzawj8qbz7723p9hlrsr-gawk-4.2.1/bin/gawk -f"
checking for references to /build in /nix/store/yyihr4chb1vvm90wk8p06d5g0cndhx3w-m17n-db-1.8.0...
/nix/store/yyihr4chb1vvm90wk8p06d5g0cndhx3w-m17n-db-1.8.0
```
