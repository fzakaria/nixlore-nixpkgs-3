From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bacula: 9.2.1 -> 9.2.2
Date: Tue, 20 Nov 2018 03:30:44 +0000
Message-ID: <50822.c440125275@nixpkgs.nixlore.dev>
In-Reply-To: <50822@nixpkgs.nixlore.dev>
References: <50822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50822#issuecomment-440125275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50822&attempt_id=11a2fa44-c351-4760-acb3-938b38b52308)

Attempted: bacula

Partial log (click to expand)
```
/nix/store/nnjwfihp95z1d7dyi6npbvlqrvkicgnj-bacula-9.2.2/etc/bacula_config: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/nnjwfihp95z1d7dyi6npbvlqrvkicgnj-bacula-9.2.2/etc/create_sqlite3_database: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/nnjwfihp95z1d7dyi6npbvlqrvkicgnj-bacula-9.2.2/etc/baculabackupreport: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/nnjwfihp95z1d7dyi6npbvlqrvkicgnj-bacula-9.2.2/etc/drop_bacula_database: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/nnjwfihp95z1d7dyi6npbvlqrvkicgnj-bacula-9.2.2/etc/make_sqlite3_tables: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/nnjwfihp95z1d7dyi6npbvlqrvkicgnj-bacula-9.2.2/sbin/bacula: interpreter directive changed from " /bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/nnjwfihp95z1d7dyi6npbvlqrvkicgnj-bacula-9.2.2/sbin/btraceback: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/nnjwfihp95z1d7dyi6npbvlqrvkicgnj-bacula-9.2.2...
moving /nix/store/nnjwfihp95z1d7dyi6npbvlqrvkicgnj-bacula-9.2.2/sbin/* to /nix/store/nnjwfihp95z1d7dyi6npbvlqrvkicgnj-bacula-9.2.2/bin
/nix/store/nnjwfihp95z1d7dyi6npbvlqrvkicgnj-bacula-9.2.2
```
