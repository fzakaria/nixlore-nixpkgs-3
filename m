From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb galera: 25.3.23 -> 25.3.24
Date: Sat, 06 Oct 2018 14:02:10 +0000
Message-ID: <47905.c427576143@nixpkgs.nixlore.dev>
In-Reply-To: <47905@nixpkgs.nixlore.dev>
References: <47905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47905#issuecomment-427576143
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47905&attempt_id=c68e8525-a7f7-409e-984a-1a3b622b9e32)

Attempted: mariadb.galera

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jiza3wwji618mrxdglbm2q55p47rs4xh-mariadb-galera-25.3.24
shrinking /nix/store/jiza3wwji618mrxdglbm2q55p47rs4xh-mariadb-galera-25.3.24/bin/garbd
shrinking /nix/store/jiza3wwji618mrxdglbm2q55p47rs4xh-mariadb-galera-25.3.24/lib/galera/libgalera_smm.so
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jiza3wwji618mrxdglbm2q55p47rs4xh-mariadb-galera-25.3.24/lib  /nix/store/jiza3wwji618mrxdglbm2q55p47rs4xh-mariadb-galera-25.3.24/bin
patching script interpreter paths in /nix/store/jiza3wwji618mrxdglbm2q55p47rs4xh-mariadb-galera-25.3.24
checking for references to /build in /nix/store/jiza3wwji618mrxdglbm2q55p47rs4xh-mariadb-galera-25.3.24...
/nix/store/jiza3wwji618mrxdglbm2q55p47rs4xh-mariadb-galera-25.3.24
```
