From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireless-regdb: 2018.09.07 -> 2018.10.24
Date: Fri, 26 Oct 2018 05:39:24 +0000
Message-ID: <49131.c433292424@nixpkgs.nixlore.dev>
In-Reply-To: <49131@nixpkgs.nixlore.dev>
References: <49131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49131#issuecomment-433292424
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49131&attempt_id=88006090-bd83-42f6-9941-52bf163d988d)

Attempted: wireless-regdb

Partial log (click to expand)
```
install -m 755 -d /nix/store/d61f234wax2jqa6qssfvapaa93917r7q-wireless-regdb-2018.10.24//share/man//man5/
install -m 644 -t /nix/store/d61f234wax2jqa6qssfvapaa93917r7q-wireless-regdb-2018.10.24//share/man//man5/ regulatory.bin.5.gz regulatory.db.5.gz
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d61f234wax2jqa6qssfvapaa93917r7q-wireless-regdb-2018.10.24
gzipping man pages under /nix/store/d61f234wax2jqa6qssfvapaa93917r7q-wireless-regdb-2018.10.24/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d61f234wax2jqa6qssfvapaa93917r7q-wireless-regdb-2018.10.24/lib
patching script interpreter paths in /nix/store/d61f234wax2jqa6qssfvapaa93917r7q-wireless-regdb-2018.10.24
checking for references to /build in /nix/store/d61f234wax2jqa6qssfvapaa93917r7q-wireless-regdb-2018.10.24...
/nix/store/d61f234wax2jqa6qssfvapaa93917r7q-wireless-regdb-2018.10.24
```
