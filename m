From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bacula: 9.2.1 -> 9.2.2
Date: Tue, 20 Nov 2018 03:31:58 +0000
Message-ID: <50822.c440125455@nixpkgs.nixlore.dev>
In-Reply-To: <50822@nixpkgs.nixlore.dev>
References: <50822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50822#issuecomment-440125455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50822&attempt_id=0ffad1bd-97cb-4a6d-acf7-3d8d15c25e2c)

Attempted: bacula

Partial log (click to expand)
```
/nix/store/w9gp8w6h38vhy9qfji1a84ii95gz1rz6-bacula-9.2.2/etc/make_sqlite3_tables: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/w9gp8w6h38vhy9qfji1a84ii95gz1rz6-bacula-9.2.2/etc/mtx-changer: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/w9gp8w6h38vhy9qfji1a84ii95gz1rz6-bacula-9.2.2/etc/tapealert: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/w9gp8w6h38vhy9qfji1a84ii95gz1rz6-bacula-9.2.2/etc/update_bacula_tables: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/w9gp8w6h38vhy9qfji1a84ii95gz1rz6-bacula-9.2.2/etc/update_postgresql_tables: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/w9gp8w6h38vhy9qfji1a84ii95gz1rz6-bacula-9.2.2/etc/update_sqlite3_tables: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/w9gp8w6h38vhy9qfji1a84ii95gz1rz6-bacula-9.2.2/sbin/bacula: interpreter directive changed from " /bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/w9gp8w6h38vhy9qfji1a84ii95gz1rz6-bacula-9.2.2/sbin/btraceback: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
moving /nix/store/w9gp8w6h38vhy9qfji1a84ii95gz1rz6-bacula-9.2.2/sbin/* to /nix/store/w9gp8w6h38vhy9qfji1a84ii95gz1rz6-bacula-9.2.2/bin
/nix/store/w9gp8w6h38vhy9qfji1a84ii95gz1rz6-bacula-9.2.2
```
