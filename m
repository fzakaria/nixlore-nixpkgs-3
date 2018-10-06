From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb galera: 25.3.23 -> 25.3.24
Date: Sat, 06 Oct 2018 14:01:35 +0000
Message-ID: <47905.c427576101@nixpkgs.nixlore.dev>
In-Reply-To: <47905@nixpkgs.nixlore.dev>
References: <47905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47905#issuecomment-427576101
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47905&attempt_id=d703b008-4d3c-407f-aab8-5e762d02473a)

Attempted: mariadb.galera

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z895wgjgz02m8ai78jyzc7i2qm5ldyp0-mariadb-galera-25.3.24
shrinking /nix/store/z895wgjgz02m8ai78jyzc7i2qm5ldyp0-mariadb-galera-25.3.24/lib/galera/libgalera_smm.so
shrinking /nix/store/z895wgjgz02m8ai78jyzc7i2qm5ldyp0-mariadb-galera-25.3.24/bin/garbd
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z895wgjgz02m8ai78jyzc7i2qm5ldyp0-mariadb-galera-25.3.24/lib  /nix/store/z895wgjgz02m8ai78jyzc7i2qm5ldyp0-mariadb-galera-25.3.24/bin
patching script interpreter paths in /nix/store/z895wgjgz02m8ai78jyzc7i2qm5ldyp0-mariadb-galera-25.3.24
checking for references to /build in /nix/store/z895wgjgz02m8ai78jyzc7i2qm5ldyp0-mariadb-galera-25.3.24...
/nix/store/z895wgjgz02m8ai78jyzc7i2qm5ldyp0-mariadb-galera-25.3.24
```
