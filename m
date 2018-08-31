From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bareos: 17.2.5 -> 17.2.7
Date: Fri, 31 Aug 2018 05:59:36 +0000
Message-ID: <45846.c417560506@nixpkgs.nixlore.dev>
In-Reply-To: <45846@nixpkgs.nixlore.dev>
References: <45846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45846#issuecomment-417560506
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45846&attempt_id=1c566c40-5303-4999-a31f-d260eb493b37)

Attempted: bareos

Partial log (click to expand)
```
/nix/store/rg3xqxnfmmlpcf55xjqrx341s1gm7zc9-bareos-17.2.7/etc/bareos/drop_bareos_database: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/rg3xqxnfmmlpcf55xjqrx341s1gm7zc9-bareos-17.2.7/etc/bareos/delete_catalog_backup: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/rg3xqxnfmmlpcf55xjqrx341s1gm7zc9-bareos-17.2.7/etc/bareos/make_bareos_tables: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/rg3xqxnfmmlpcf55xjqrx341s1gm7zc9-bareos-17.2.7/etc/bareos/bareos-config: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/rg3xqxnfmmlpcf55xjqrx341s1gm7zc9-bareos-17.2.7/etc/bareos/make_catalog_backup: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/rg3xqxnfmmlpcf55xjqrx341s1gm7zc9-bareos-17.2.7/etc/bareos/bareos-ctl-dir: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/rg3xqxnfmmlpcf55xjqrx341s1gm7zc9-bareos-17.2.7/etc/bareos/bareos-ctl-sd: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/rg3xqxnfmmlpcf55xjqrx341s1gm7zc9-bareos-17.2.7/etc/bareos/bareos-ctl-funcs: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/rg3xqxnfmmlpcf55xjqrx341s1gm7zc9-bareos-17.2.7...
/nix/store/rg3xqxnfmmlpcf55xjqrx341s1gm7zc9-bareos-17.2.7
```
