From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update all supported postgresql versions (Fixes CVE-2018-16850)
Date: Fri, 09 Nov 2018 10:17:47 +0000
Message-ID: <49906.c437314729@nixpkgs.nixlore.dev>
In-Reply-To: <49906@nixpkgs.nixlore.dev>
References: <49906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49906#issuecomment-437314729
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49906&attempt_id=0e03ef01-6e05-499b-8a2b-bd00ee32d629)

Attempted: postgresql_10, postgresql_11, postgresql_9_3, postgresql_9_4, postgresql_9_5, postgresql_9_6

Partial log (click to expand)
```
checking for references to /build in /nix/store/lx90m7zlc0gg1nynsb1rb1zyfnb8qcc2-postgresql-10.6-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/7dgzwl9cv4jc8w0781r7br0g5nqkcbfc-postgresql-10.6-doc
strip is /nix/store/426i2d272x6c8j4shwl1377xj2cf1ijj-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/7dgzwl9cv4jc8w0781r7br0g5nqkcbfc-postgresql-10.6-doc
checking for references to /build in /nix/store/7dgzwl9cv4jc8w0781r7br0g5nqkcbfc-postgresql-10.6-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/fi8j9zm11nv9q8cxyqh8q9x24j3gjh9d-postgresql-10.6-man
gzipping man pages under /nix/store/fi8j9zm11nv9q8cxyqh8q9x24j3gjh9d-postgresql-10.6-man/share/man/
strip is /nix/store/426i2d272x6c8j4shwl1377xj2cf1ijj-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/fi8j9zm11nv9q8cxyqh8q9x24j3gjh9d-postgresql-10.6-man
checking for references to /build in /nix/store/fi8j9zm11nv9q8cxyqh8q9x24j3gjh9d-postgresql-10.6-man...
```
