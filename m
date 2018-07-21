From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfilezilla: 0.12.3 -> 0.13.0
Date: Sat, 21 Jul 2018 23:14:59 +0000
Message-ID: <43933.c406829351@nixpkgs.nixlore.dev>
In-Reply-To: <43933@nixpkgs.nixlore.dev>
References: <43933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43933#issuecomment-406829351
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43933&attempt_id=6f3f9576-07db-47a7-a2e5-a7777a3f6339)

Attempted: libfilezilla

Partial log (click to expand)
```
make[2]: Leaving directory '/build/libfilezilla-0.13.0/tests'
make[1]: Leaving directory '/build/libfilezilla-0.13.0/tests'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6igai1x6dp0pzwzkl8nqlcy7y51ms1v9-libfilezilla-0.13.0
shrinking /nix/store/6igai1x6dp0pzwzkl8nqlcy7y51ms1v9-libfilezilla-0.13.0/lib/libfilezilla.so.0.0.0
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6igai1x6dp0pzwzkl8nqlcy7y51ms1v9-libfilezilla-0.13.0/lib
patching script interpreter paths in /nix/store/6igai1x6dp0pzwzkl8nqlcy7y51ms1v9-libfilezilla-0.13.0
checking for references to /build in /nix/store/6igai1x6dp0pzwzkl8nqlcy7y51ms1v9-libfilezilla-0.13.0...
/nix/store/6igai1x6dp0pzwzkl8nqlcy7y51ms1v9-libfilezilla-0.13.0
```
