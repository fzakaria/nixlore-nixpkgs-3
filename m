From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.table: 1.9.20 -> 1.9.21
Date: Fri, 07 Sep 2018 02:50:32 +0000
Message-ID: <46265.c419304805@nixpkgs.nixlore.dev>
In-Reply-To: <46265@nixpkgs.nixlore.dev>
References: <46265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46265#issuecomment-419304805
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46265&attempt_id=279d7e33-6c8f-4e07-918e-5f3765f93d8c)

Attempted: ibus-engines.table

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f02xbdmkljwib20kcqvgpkjvrp6jk7dr-ibus-table-1.9.21
gzipping man pages under /nix/store/f02xbdmkljwib20kcqvgpkjvrp6jk7dr-ibus-table-1.9.21/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f02xbdmkljwib20kcqvgpkjvrp6jk7dr-ibus-table-1.9.21/lib  /nix/store/f02xbdmkljwib20kcqvgpkjvrp6jk7dr-ibus-table-1.9.21/libexec  /nix/store/f02xbdmkljwib20kcqvgpkjvrp6jk7dr-ibus-table-1.9.21/bin
patching script interpreter paths in /nix/store/f02xbdmkljwib20kcqvgpkjvrp6jk7dr-ibus-table-1.9.21
/nix/store/f02xbdmkljwib20kcqvgpkjvrp6jk7dr-ibus-table-1.9.21/libexec/ibus-engine-table: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/f02xbdmkljwib20kcqvgpkjvrp6jk7dr-ibus-table-1.9.21/libexec/ibus-setup-table: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/f02xbdmkljwib20kcqvgpkjvrp6jk7dr-ibus-table-1.9.21/bin/ibus-table-createdb: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/f02xbdmkljwib20kcqvgpkjvrp6jk7dr-ibus-table-1.9.21...
```
