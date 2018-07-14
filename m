From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] percona-xtrabackup: 2.4.9 -> 2.4.12
Date: Sat, 14 Jul 2018 06:12:52 +0000
Message-ID: <43413.c405002149@nixpkgs.nixlore.dev>
In-Reply-To: <43413@nixpkgs.nixlore.dev>
References: <43413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43413#issuecomment-405002149
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43413&attempt_id=f1777042-e1df-4770-a4ae-d40f07add863)

Attempted: percona-xtrabackup

Partial log (click to expand)
```
shrinking /nix/store/za1g5xa444wbssy6x4hy1hqdk2lp5a3g-percona-xtrabackup-2.4.12/bin/xbcloud
shrinking /nix/store/za1g5xa444wbssy6x4hy1hqdk2lp5a3g-percona-xtrabackup-2.4.12/bin/xbcrypt
shrinking /nix/store/za1g5xa444wbssy6x4hy1hqdk2lp5a3g-percona-xtrabackup-2.4.12/lib/plugin/keyring_file.so
shrinking /nix/store/za1g5xa444wbssy6x4hy1hqdk2lp5a3g-percona-xtrabackup-2.4.12/lib/plugin/keyring_vault.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/za1g5xa444wbssy6x4hy1hqdk2lp5a3g-percona-xtrabackup-2.4.12/lib  /nix/store/za1g5xa444wbssy6x4hy1hqdk2lp5a3g-percona-xtrabackup-2.4.12/bin
patching script interpreter paths in /nix/store/za1g5xa444wbssy6x4hy1hqdk2lp5a3g-percona-xtrabackup-2.4.12
/nix/store/za1g5xa444wbssy6x4hy1hqdk2lp5a3g-percona-xtrabackup-2.4.12/bin/xbcloud_osenv: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/za1g5xa444wbssy6x4hy1hqdk2lp5a3g-percona-xtrabackup-2.4.12...
/nix/store/za1g5xa444wbssy6x4hy1hqdk2lp5a3g-percona-xtrabackup-2.4.12
```
